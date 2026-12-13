# Firebase push notifications

The Node.js 22 Functions package exports `helpRequestCreated`, `helpRequestClaimed`, and `checkLateCycles`. Deploy to a Firebase project on the Blaze plan. Set `FUNCTIONS_REGION` in `functions/.env.<project-id>` to a region compatible with the project's Firestore location if it differs from the default `us-central1`. The Functions runtime uses application default credentials.

```sh
cd functions
npm ci
npm test
cd ..
firebase deploy --only functions --project <project-id>
```

Deploy the application's Firestore rules through the existing rules workflow. Users need permission to write their own `fcmToken` without changing other profile fields. Help requests must validate the requester, seat ownership, assignment, and allowed status transitions. Keep `notificationState` server-only.

## Android and iOS

- Use the Firebase Android app that matches the application ID. Place its `google-services.json` in `android/app/` for native initialization, including background delivery. Use a device or emulator with Google Play services.
- Use the Firebase Apple app that matches the Runner bundle ID. Add its `GoogleService-Info.plist` to the Runner target in Xcode. Enable Push Notifications on the Apple App ID and in the provisioning profile. Upload the APNs authentication key to Firebase. Use a signed build on an iPhone to verify delivery.
- A signed-in user is prompted for permission. The app merges the token into `users/{uid}`, refreshes it when FCM rotates it, and attempts to remove the device registration during app sign-out. The schema stores one token per user, so the latest device to register receives pushes. The app uses the registration-token APIs for compatibility with this schema. Keep Firebase Installation ID registration disabled in the native messaging configuration.
- Flutter displays a local notification in the foreground. Android and iOS present the FCM alert while the app is backgrounded or terminated. Tapping the alert opens the app.

## Firestore behavior

- Creation broadcasts to seated, non-standby members with matching slot ownership, including the requester. The claim transition alerts only the original requester.
- The hourly job evaluates the existing schedule for each Khatma. It uses stored first deadlines, recurring local Maghrib for daily or weekly schedules, and fixed lengths for monthly and legacy schedules. On first run it processes the most recently ended cycle for each Khatma. Subsequent runs advance through any missed cycles. It evaluates occupied or volunteer-assigned seats using the membership and assignment data available at closure.
- The job leaves completed readings intact, updates stored unfinished readings, and creates `readings/late_c{cycle}_s{slot}` with `status: 'late'` for missing readings. This keeps completion IDs available for valid offline sync. When analyzing history, prefer a completed reading over a late record for the same assignment. Cycle progress and a pending admin notification are stored transactionally at `notificationState/cycles`.
- Firestore may redeliver trigger events. Stable Android tags and APNs collapse IDs reduce duplicate alerts. FCM delivery can still repeat after an uncertain send.

## Device verification

1. Sign in as members on two devices, grant permission, and check that each profile contains a token.
2. With the help-request client and security rules available, open a request for a current assignment. Verify the Arabic alert for active members in the foreground and background. Claim the request from the other account and verify that only the requester receives the claim alert. Confirm that a standby account receives neither broadcast.
3. In a test Firebase project, use a Khatma with an ended cycle, one completed reading and one unfinished assignment. Run the Cloud Scheduler job and verify the late record and the admin notification. Run it again and verify the cycle is not processed again.
