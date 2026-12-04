---
name: create-feature
description: Build a new feature or screen for the "ختمة" app using Riverpod, Clean Architecture, and Drift (Offline-First). Use when asked to create a new feature.
---

Follow `PROJECT_RULES.md`. Execute the steps in order.

## 0. Plan, clarify, and branch first
- Read `docs/contracts/<feature>.md`. If missing, ask questions. Ensure no Quranic text is displayed.
- Create a branch: `feature/<name>`. Never work on main.

## 1. Domain (lib/features/<name>/domain/)
- Pure Entities (equatable only; e.g., `Khatma`, `Assignment`). Match the Firestore schema.
- Repository interface returning `Either<Failure, T>`.
- One UseCase per operation, starting with `AppLogger.log('🚀 Executing: <Name>UseCase')`.

## 2. Data (lib/features/<name>/data/)
- Models extend Entities, with `fromFirestore`/`toFirestore` and `fromDrift`/`toDrift`.
- **RemoteDataSource:** Use `cloud_firestore`. Handle Firebase security rule exceptions. Log function name and status.
- **LocalDataSource (Drift):** MANDATORY. Create Drift tables that mirror the Firebase schema for offline caching (e.g., `KhatmasTable`, `ReadingsTable`).
- **RepositoryImpl:** Listen to Drift for immediate UI updates. Sync changes to Firestore in the background when internet is available. Map Firebase rules violations (e.g., max 30 members, gender mismatch) to clear Failure messages.

## 3. Presentation (presentation/)
- **Riverpod:** Use `@riverpod` code generation (Notifier / AsyncNotifier). NEVER use Bloc.
- **State:** Use `AsyncValue` for handling Loading, Data, Error. Handle Offline state explicitly (e.g., a `bool isSyncing` flag in the state).
- Log the Notifier initialization and state changes.

## 4. UI (pages/, widgets/)
- Use `ConsumerWidget` or `ConsumerStatefulWidget`.
- Use `ref.watch(provider)` for state and `ref.read(provider.notifier).method()` for actions.
- Loading as Skeleton; clear Empty, Error, and Offline views (e.g., show a "Pending Sync" icon if the data is in Drift but not yet in Firestore).
- Files under 150 lines. Use RTL, `flutter_screenutil`, and Arabic text.

## 5. Wiring
- Register DataSources, Repositories, UseCases in `DI_FILE` (get_it). 
- Register Riverpod providers. Add route in `ROUTER_DIR`.

## 6. Verify & PR
- `dart format .`, `flutter analyze`, `flutter test` (test UseCases and Notifiers).
- Push and open PR. Summarize Drift tables created, Riverpod providers added, and sync logic.

## 7.Design

https://www.figma.com/design/1ikoPdwigxqARDTP11CSvN/Untitled?node-id=0-1&p=f&t=iuG27ek4HfhCiiqm-0