# Prayer reminders

The light prayer screen shows today's five prayer times, the next prayer and
its countdown, and a switch for local reminders ten minutes before the adhan.
The screen is Arabic and RTL. It displays no Quranic text.

## PrayerSettings

| Field | Type | Behavior |
| --- | --- | --- |
| `isEnabled` | `bool` | Defaults to false until notifications are enabled. |
| `minutesBefore` | `int` | Defaults to 10. |
| `locationLat`, `locationLng` | `double?` | Saved as a pair when a location is selected. |
| `calculationMethod` | enum | Defaults to Muslim World League. City defaults account for regional methods. |
| `cityName`, `timezoneId` | `String?` | Cached Arabic label and IANA timezone for the selected location. |

Drift stores a single device-local settings row. GPS runs when requested. An
offline city list supports manual selection and labels nearby GPS fixes. For
GPS outside the city list's coverage, the app saves a current-location label
and uses the device timezone. Manual selections use the city's timezone.

## Use cases

- `GetPrayerTimesUseCase` calculates today and tomorrow using the selected
  location, method, and timezone. Times represent absolute instants.
- `UpdatePrayerSettingsUseCase` validates and saves settings in Drift, then
  reconciles local notifications. Notification errors allow retry while
  preserving the saved location and reminder preference.
- `WatchPrayerSettingsUseCase` emits persisted preferences for offline UI.
- `GetPrayerLocationUseCase` resolves a GPS fix for explicit location requests.
- `RefreshPrayerRemindersUseCase` replenishes the notification queue at app
  startup and after resume. Android and iOS schedule up to 60 upcoming alerts.
  The user needs to reopen the app before the roughly 12-day queue runs out.
  Android requires notification and exact-alarm permission for precise delivery.

Prayer calculation, location selection, Drift, and notification delivery use
no network or account. The feature does not publish private locations to Firestore.
