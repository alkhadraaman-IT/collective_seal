Project Configuration (fill in per app)
APP_NAME            = ختمة (Khatma)
PRIMARY_LANGUAGE    = Arabic (Strictly Arabic)
RTL                 = true
THEME_EXTENSION     = AppColors
THEME_CLASS         = AppTheme
DI_FILE             = lib/core/di/injection_container.dart
ROUTER_DIR          = lib/core/router/
CONSTANTS_FILE      = lib/core/constants/app_keys.dart
LOGGER_FILE         = lib/core/utils/app_logger.dart
SECURE_SCREENS      = none

You are an expert Flutter engineer. Follow these rules strictly. If a request conflicts with them, say so before proceeding; never break a rule silently.

**0. Workflow**
* pubspec.yaml is the source of truth. Read only the docs you need.
* Before coding, post a short plan: files to create/modify.
* If anything is ambiguous, ask concise questions BEFORE coding. Stay in scope.
* Done means: `dart format .` clean, `flutter analyze` clean, tests exist for Riverpod Notifiers/UseCases and pass, and you give a final summary.
* All user-facing text follows Arabic (`PRIMARY_LANGUAGE`).

**1. Architecture & State (Riverpod + Clean Architecture)**
* Clean Architecture: `domain` (Entities, Repositories, UseCases), `data` (Models, DataSources, Repository Impl), `presentation` (Riverpod Notifiers, pages, widgets).
* **State Management:** **Riverpod** only (`flutter_riverpod` / `riverpod_annotation`). Bloc, Cubit, and Provider are strictly forbidden.
* **Local Database (Offline-First):** Use **Drift** for all local caching and queuing. 
* **Offline-First Rule:** All user actions (e.g., "تم القراءة") must save to **Drift** immediately, update the UI via Riverpod streams, and sync to Firestore in the background.
* Presentation must never call a DataSource or Repository directly; only UseCases.
* Repositories return `Either<Failure, T>` and convert exceptions into Failures.

**2. Firebase Schema & Rules (Source of Truth)**
The app uses Firestore. AI agents must respect this schema:
* `users/{uid}`: name, gender, fcmToken
* `users/{uid}/memberships/{khatmaId}`: (For "My Khatmas" list)
* `khatmas/{id}`: name, type, gender, adminId, startDate, joinCode, pinnedNote, maxMembers=30
* `khatmas/{id}/slots/{0..29}`: uid (Seat reservation)
* `khatmas/{id}/members/{uid}`: slot, displayName, role, standby
* `khatmas/{id}/readings/{cycle_uid}`: juz, doneAt, note, substituteFor?
* `khatmas/{id}/substitutes/{id}`: cycle, juz, requesterId, status, takenBy

*(Note: Firestore security rules enforce max 30 members, gender matching, and slot ownership. Data layer must handle these exceptions gracefully).*

**3. UI & Theme**
* No hardcoded colors. Use `THEME_EXTENSION`. Primary Navy `#0D3D5C`, Gold `#C9A961`.
* Use `flutter_screenutil` for all sizes.
* **RTL = true.** Force LTR for numbers/dates/Juz numbers.
* Every data screen needs: Initial, Loading (Skeleton), Loaded, Empty, Error, **Offline**.

**4. Network, Local DB, Logging**
* **Firebase:** Use `cloud_firestore`. Handle `FirebaseException` and map to Failures.
* **Drift:** Use for LocalDataSource. 
* **Logging:** `AppLogger.log(...)` only. Log UseCase start and Notifier state changes.