# Khatma (ختمة) Developer Handover

## 1. Project Overview

Khatma is an Arabic, right-to-left Flutter app for groups that want to complete the Qur’an together. A khatma divides the Qur’an’s 30 juz’ (أجزاء) among seats in a reading group. Assignments rotate each cycle. Members read from their own mushaf, log completion, and can volunteer for unfilled parts or help another member finish their assignment. Group organizers create khatmas, monitor group progress, and view the roster.

The app is intended for Arabic-speaking families, friends, and Qur’an circles. It keeps reading progress available when connectivity is intermittent. Home (ختماتي) is the main entry point for memberships, deadlines, assigned parts, and group progress.

This handover describes the `main` baseline at `c16c9eb` and the separate release work on `feature/dark-theme` at `ae1ca66`. The two commits have different Firebase and platform setup requirements.

## 2. Tech Stack

| Technology | Role |
| --- | --- |
| Flutter and Dart | Arabic RTL UI, named routes, Material styling, Cairo typography, and Android/iOS builds. Check the Dart SDK constraint and package versions in [pubspec.yaml](pubspec.yaml) and the resolved versions in [pubspec.lock](pubspec.lock). |
| Riverpod and GetIt | Riverpod providers and annotated notifiers expose application state. GetIt wires use cases, repositories, and data sources at startup. |
| Drift and SQLite | Offline-first storage, reactive queries, schema migrations, and pending operations for supported writes. |
| Firebase Authentication | Email/password sign-in using an existing account. The Firebase UID scopes local account data, Firestore access, and sync work. |
| Cloud Firestore | Shared khatmas, membership indexes, reserved seats, reading and help-request records, and owner-only statistics history. The checked-in rules define client access. |
| Cloud Functions for Firebase and FCM | Second-generation Node.js 22 functions on `feature/dark-theme` react to help requests and close overdue cycles. Firebase Cloud Messaging delivers alerts through the mobile client on the same branch. |
| Adhan and timezone libraries | Calculate Maghrib for the group's chosen city and support the separate on-device Prayer Reminder (مذكرة الصلاة). |

## 3. Architecture

The code is organized by feature under [lib/features](lib/features). Shared authentication, routing, dependency wiring, logging, and theme code live under [lib/core](lib/core).

| Layer | Responsibility |
| --- | --- |
| Domain | Entities, repository contracts, use cases, and business rules. Start here for schedules, cycle identifiers, assignment rotation, help-request states, and statistics calculations. Expected failures are exposed through feature contracts, commonly as `Either<Failure, T>`. |
| Data | Drift tables and queries, Firestore adapters, model mapping, and repository implementations. Repositories coordinate local reads and writes, remote transactions, retries, and cache invalidation. |
| Presentation | Flutter pages and widgets render Riverpod state and invoke use cases. Notifiers subscribe to feature streams and expose loading, populated, empty, error, and offline states where applicable. |

[lib/main.dart](lib/main.dart) initializes dependencies, mounts a session-scoped `ProviderScope`, and starts the prayer reminder lifecycle. [injection_container.dart](lib/core/di/injection_container.dart) wires the feature dependencies. [app_router.dart](lib/core/router/app_router.dart) defines navigation and signs users in before protected routes when Firebase is configured.

For an offline-capable write such as marking a reading complete, the use case first persists a Drift record with a pending-sync flag. Drift emits the changed query result, and Riverpod updates the page immediately. The repository retries pending work in the background under the originating UID and reconciles the result with Firestore. Confirmed membership loss invalidates the relevant cached access. Actions that need shared consensus, such as claiming a vacancy, require an online Firestore transaction.

[KhatmaDatabase](lib/features/khatma/data/khatma_database.dart) is at schema version 10 on this baseline. It stores khatmas, membership and reading data, pending work, notes, roster/statistics caches, and dua acknowledgements. Prayer settings use a separate [Drift database](lib/features/prayer_reminder/data/prayer_database.dart). When changing tables, update the schema version and migration, regenerate the `.g.dart` files, and exercise an upgrade from an existing database with [the migration tests](test/khatma_database_migration_test.dart).

### Firestore paths to know

| Path | Purpose |
| --- | --- |
| `users/{uid}` | Display name, gender, and the optional FCM token. |
| `users/{uid}/memberships/{khatmaId}` | Account-scoped index for Home. |
| `users/{uid}/statsHistory/{entry}` | Owner-readable history written by a trusted backend, including the `coverage` marker. |
| `khatmas/{id}` | Group metadata, schedule and time zone, invite code, admin UID, and capacity. |
| `khatmas/{id}/members/{uid}` and `slots/{slot}` | Roster and seat ownership. A seated active member holds the slot in their membership record. |
| `khatmas/{id}/assignments/{assignmentId}` and `readings/{readingId}` | Vacancy assignments and reading records. |
| `khatmas/{id}/helpRequests/{assignmentId}` | Help-request lifecycle for an assigned part. |
| `khatmas/{id}/notificationState/cycles` | Server-only cycle closure and notification progress on the release branch. |

Consult [firestore.rules](firestore.rules) and the [Firestore contract](docs/contracts/firestore.md) before changing any shared write. Several operations use atomic writes so rules can validate the resulting documents together.

## 4. Core Features Built

### Auth and Account (حسابي)

The app signs in with an existing Firebase email/password account. The account page reads the email from Auth and the display name from `users/{uid}`. Drift caches the profile by UID. A cached profile also lets a signed-in user create a khatma while offline when its other prerequisites are met.

[SessionCoordinator](lib/core/auth/session_coordinator.dart) issues tokens tied to the UID and session generation. Repositories check these tokens around asynchronous work to keep stale listeners or sync jobs from applying results after an account switch. Sign-out checks pending creation, reading, and help-request work, then offers the user a chance to retry syncing or explicitly discard it. Cleanup is scoped to the departing UID and can resume after interruption. The app rebuilds the Riverpod scope when that session ends. See the [account contract](docs/contracts/account.md).

### Khatma Creation and Joining (إنشاء ختمة والانضمام)

The organizer chooses a name, group category, cycle type, city, and start date. The category must match the creator’s profile. A Khatma has 30 seats, numbered 0–29. Creation assigns seat 0 and the `admin` role to the organizer. Drift saves the new group immediately. The Firestore transaction later writes the group, creator membership, reserved seat, and the creator’s membership index together.

Daily cycles run from Maghrib to the next day's Maghrib in the chosen city. Weekly cycles run from Friday Maghrib to the following Friday Maghrib. Monthly cycles begin at UTC midnight and run in 30-day intervals. New groups persist an explicit schedule with city and IANA time zone, anchor date, and first UTC boundaries. Existing groups without a schedule retain the legacy fixed-interval calculation from `startDate`. See the [creation contract](docs/contracts/create_khatma.md) and [Home contract](docs/contracts/home.md).

The creation flow exposes an invite code, or builds an invite link when `KHATMA_INVITE_URL` points to a hosted join page. On `main`, the Join action (انضم لختمة) displays an unavailable message. A working invite redemption flow and provisioning of additional memberships still require a client route and a trusted write path that validates category, capacity, and seat ownership. The vacancy volunteer action assigns a reader for a cycle and leaves permanent seat ownership unchanged.

### Wird (وردي)

The Wird page shows the current assignment and deadline. For seated members, `juz = ((slot + cycle - 1) % 30) + 1`. Scheduled groups use seat-based reading IDs such as `c{cycle}_s{slot}`. Legacy personal readings retain `{cycle}_{uid}` so older data and pending entries can still sync. Group progress counts unique completed seats out of 30, including locally pending completions. Personal notes stay in Drift under UID, khatma, and cycle.

Members can claim an unfilled assignment online, then record its completion offline. The help action (اقرأ عني) uses a deterministic assignment ID and can queue an open request when disconnected. The shared feed requires confirmed online membership. Claiming is transactional, and fulfilling a request records the substitute reading and updates the request atomically. If the owner completes the reading first, the transaction cancels the outstanding request. See the [Wird contract](docs/contracts/wird.md).

### Statistics (إحصاءاتي) and Member Management (إدارة الأعضاء)

Personal statistics show completed personal cycles, juz’ read, on-time commitment, milestones, and a six-month chart. The repository merges local readings, including pending records, with trusted history without double-counting. Complete historical commitment data depends on an assignment ledger that includes missed assignments and prior memberships. Use the [statistics contract](docs/contracts/stats.md) and [backfill script](scripts/backfill_stats_history.py) when restoring older history.

The admin-only roster displays active and standby members, offers local name search, and shows assigned parts and commitment where data is available. The latest authorized roster is cached by admin UID and khatma for offline use. The roster is read-only. Add, remove, and move-to-standby actions are UI placeholders. The rules support a separate atomic admin transfer that has no client action. See the [roster contract](docs/contracts/member_management.md).

### Dua Modal (دعاء الختمة) and Dark Theme (المظهر الداكن)

The dua dialog can appear after eligible personal or group completion. Its acknowledgement is persisted in Drift per UID, khatma, cycle, and trigger so reopening the app does not repeat an acknowledged prompt. Personal and group completion have separate triggers.

`feature/dark-theme` adds an Appearance page (المظهر), dark colors via `AppColors`, and a Riverpod theme-mode notifier backed by a Drift preference for system, light, or dark mode. On `main`, `MaterialApp` uses the light theme and the Appearance route is a placeholder.

## 5. Branch Map

The table covers the local branch refs and the GitHub heads verified for this handover. Commit anchors identify the original work if a branch is deleted. Some early changes were integrated through later commits, so a branch tip can sit outside `main` even when its feature is present there.

| Branch | Tip | Responsibility |
| --- | --- | --- |
| `main` | `c16c9eb` | Integrates the app, Firestore rules, and the rules emulator suite. The tip’s notification commit subject refers to changes whose deployable Functions and FCM client are on the release branch. |
| `feature/auth` | `25f374d` | Early authentication branch that still points to the initial Flutter scaffold. The working sign-in flow is in the later shared auth and creation navigation code on `main`. |
| `feature/home` | `cb03caa` | Built Home (ختماتي), its cards and navigation, and the membership and reading state that drives them. |
| `feature/khatma` | `727ea05` | Introduced the offline-first creation form, creator seat bootstrap, and invite output. Creation is present on `main` through later integrated work. |
| `feature/prayer-reminder` | `3ed9575` | Developed the local prayer schedule/reminders flow. The branch also holds the local-midnight fix and iOS notification delegate fix. |
| `feature/wird` | `3641e1b` | Added current reading assignments, local journals, and offline completion tracking. |
| `feature/account` | `e7270ee` | Added the profile screen, UID-scoped profile cache, and the initial offline-safe sign-out workflow. |
| `feature/stats` | `73fb78a` | Added offline personal reading statistics, including counts, commitment, milestones, and charting. |
| `feature/member-management` | `7e4ffd3` | Added the administrator’s read-only roster, active/standby sections, and cached search. |
| `fix/schema-integration` | `272fb55` | Integrated member management and consolidated Drift schema changes and migrations. |
| `fix/signout-sync-safety` | `419e3e1` | Hardened session switching, sign-out cleanup, pending sync, and cache invalidation on membership revocation. |
| `feature/maghrib-schedule` | `6a2558f` | Added city-aware Maghrib cycle boundaries, schedule serialization, and the Drift schema v8 migration. |
| `feature/vacant-seats` | `bcf81a8` | Added per-cycle vacancy assignments, volunteer claims, and vacant-part contributions to group progress. |
| `feature/help-requests` | `bcf81a8` | Branch for requesting and claiming substitute readings. Its ref still points to the vacancy baseline, and the implementation is visible in `75dff57`. |
| `feature/late-and-succession` | `bcf81a8` | Branch for overdue assignments and admin succession. Its ref stayed at the vacancy baseline. Admin-transfer rules are in `c16c9eb`, and the overdue-cycle job is in `ae1ca66`. |
| `feature/cloud-functions` | `bcf81a8` | Branch for backend notification work. Its ref stayed at the vacancy baseline. The deployable Functions package is in `ae1ca66`. |
| `feature/dua-modal` | `75dff57` | Added the completion dua and persisted acknowledgements. This commit also contains the help-request implementation. |
| `feature/firestore-rules` | `c16c9eb` | Added the Firestore client access rules, entitlement checks, emulator tests, and permission contract. |
| `feature/dark-theme` | `ae1ca66` | Added persistent dark appearance in `0bda1a3`, merged the rules baseline, then added the release app identity, FCM registration and handling, and Node.js Functions in `ae1ca66`. |

To inspect feature history locally, use `git branch --all`, `git log --all --graph --decorate --oneline`, and `git show <commit>`.

## 6. Local Setup Guide

1. Install Flutter with a Dart SDK compatible with [pubspec.yaml](pubspec.yaml), which declares `^3.13.1` at this baseline. Set up Android Studio and the Android SDK for Android or Xcode on macOS for iOS. Use a Firebase development project for connected testing.

   ```sh
   git clone https://github.com/alkhadraaman-IT/collective_seal.git
   cd collective_seal
   flutter doctor
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```

   Run code generation from the repository root after changing Drift tables or annotated Riverpod providers. Generators produce the checked-in `.g.dart` files. For release-branch testing, run `git switch --track origin/feature/dark-theme` after cloning, or `git switch feature/dark-theme` if a local branch already exists, then repeat dependency installation and generation on that branch.

2. In Firebase Console, create or select the development project, enable Authentication → Sign-in method → Email/Password, and create its Firestore database. Create a test Auth user and a corresponding `users/{uid}` document with `name` and `gender` (`male` or `female`). Use the Auth UID as the document ID.

3. Configure the selected client checkout.

   - On `main`, the Android application ID is `com.example.collective_seal`. Its Gradle setup does not apply the Google Services plugin, so pass the Firebase options shown below to run against a configured project.
   - On `feature/dark-theme`, register Android and iOS apps as `com.khatma.app`. Download the Android app’s `google-services.json` from Firebase Console → Project settings → Your apps and save it under `android/app/`. That branch applies Google Services when the file is present. For iOS, add `GoogleService-Info.plist` to the Runner target in Xcode. Use native files for background FCM delivery and keep environment-specific configuration out of the documentation commit. [Firebase Flutter setup](https://firebase.google.com/docs/flutter/setup)

   ```sh
   flutter run --dart-define=FIREBASE_API_KEY=YOUR_API_KEY --dart-define=FIREBASE_APP_ID=YOUR_APP_ID --dart-define=FIREBASE_MESSAGING_SENDER_ID=YOUR_SENDER_ID --dart-define=FIREBASE_PROJECT_ID=YOUR_PROJECT_ID
   ```

   Supply values from the Firebase registration for the platform you run. `FIREBASE_AUTH_DOMAIN` is optional and used when needed for web. Omit the options for a native-configured run, where `flutter run` uses native defaults. Firebase initialization can fall back to local mode, so launching the UI alone does not confirm that Auth or Firestore is connected.

4. Run static analysis, Flutter tests, and the rules emulator suite. The emulator suite uses Node.js 22, Firebase CLI, and a local Firestore demo project. Use a Java runtime compatible with your installed Firestore emulator.

   ```sh
   flutter analyze
   flutter test
   firebase emulators:exec --only firestore --project demo-collective-seal-rules "node --test test_rules.js"
   ```

## 7. Deployment Steps (Pending)

1. **Prepare the release checkout and target Firebase project.** Use a reviewed release containing both the `main` rules and the Functions, FCM client, and native configuration from `ae1ca66`. `main` has the rules-only Firebase configuration. In Firebase Console confirm the project ID, Firestore location, enabled Auth provider, registered app IDs, and Blaze billing for Functions deployment. Use Node.js **22** locally to match the runtime declared in the release branch’s `firebase.json` and `functions/package.json`. Install or update Firebase CLI with `npm install -g firebase-tools`, then authenticate with `firebase login`. [Cloud Functions setup](https://firebase.google.com/docs/functions/get-started)

2. **Publish the Firestore rules.** Run the emulator suite first. From the repository root, deploy the checked-in rules to the intended Firebase project. Use the explicit project ID on every deploy command and confirm the published rules under Firestore Database → Rules.

   ```sh
   firebase deploy --only firestore:rules --project YOUR_PROJECT_ID
   ```

3. **Test and deploy the Functions.** If the default `us-central1` is unsuitable for the Firestore location, set `FUNCTIONS_REGION` in `functions/.env.YOUR_PROJECT_ID` in the release checkout. The deployed backend uses application default credentials.

   ```sh
   cd functions
   npm ci
   npm test
   cd ..
   firebase deploy --only functions --project YOUR_PROJECT_ID
   ```

   Verify `helpRequestCreated` and `helpRequestClaimed` in the Functions console. The former alerts active seated members and the latter alerts the requester. Verify the hourly UTC `checkLateCycles` Cloud Scheduler job. In a test project, exercise an ended cycle with a completed seat and an unfinished seat, check the late record and admin alert, and run the job again to verify it leaves that cycle closed. A late record uses a separate ID so an eligible offline completion still has its original write path.

4. **Configure FCM and test the signed mobile build.** Use Android hardware with Google Play services and an iPhone with a provisioning profile that enables Push Notifications. Upload the APNs authentication key in Firebase Console under Project settings → Cloud Messaging. Confirm that client permission produces an FCM token in the appropriate `users/{uid}` document. Test help request creation and claim across two seated accounts. Check Arabic alerts, foreground/background/terminated delivery, token refresh, and sign-out. Verify standby users are excluded from the help-request broadcast. [FCM for Flutter](https://firebase.google.com/docs/cloud-messaging/flutter/get-started)

5. **Confirm production behavior.** Roll out the signed mobile build against the same project, verify the production Functions and Scheduler logs, and complete the physical-device smoke tests. If the release needs historical statistics, review the dry run in the [statistics contract](docs/contracts/stats.md) and supply a verified assignment ledger before applying the backfill.

## 8. Known Limitations

- **Live FCM and Cloud Functions** still require production deployment and physical Android and iOS testing. Emulator and unit tests cover pieces of the logic. Live delivery also depends on Firebase registrations, permissions, native signing and APNs, and the deployed triggers and scheduler.
- **Release integration** is pending on `main` for the dark theme, release app IDs, FCM client, and Functions source. The `feature/dark-theme` branch is the reference for that work.
- **Invites and membership changes** still need a working join flow and trusted provisioning. The admin roster supports viewing and search. Member mutation controls are placeholders.
- **Offline boundaries** apply to work that needs a current server transaction. Vacancy claims and help-request acceptance/fulfilment require connectivity. The shared help feed is online-only, while locally queued requests and reading completions can sync later. Wird notes remain device-local.
- **Notification delivery** uses one FCM token per UID in the release implementation. The last registered device receives pushes. Trigger retries can cause duplicate delivery.
- **Statistics and cycle validation** rely on the available history and schedule data. Missing assignment history produces incomplete statistics. The client calculates recurring Maghrib boundaries, while Firestore rules cannot independently calculate those bounds for all cycles.
