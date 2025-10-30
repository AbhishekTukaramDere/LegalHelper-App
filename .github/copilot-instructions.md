### Quick context

This is a Flutter mobile app (module: `legal_helper`) organized by feature. Primary patterns:
- Feature folders under `lib/features/*` containing `views/`, `controllers/`, and `bindings`-style code.
- State & routing use GetX: `GetPage`, `BindingsBuilder`, `Get.put`, `Get.isRegistered` (see `lib/routes/app_pages.dart`).
- Data layer lives under `lib/data/` (repositories, models). Controllers depend on repositories via Get injection.
- Firebase is configured (see `lib/firebase_options.dart`, `android/app/google-services.json`, `ios/GoogleService-Info.plist`).

### What an AI agent should know first (big picture)
- Entrypoint: `lib/main.dart` (run the app with `flutter run`).
- Routes & navigation: `lib/routes/app_pages.dart` and `lib/routes/app_routes.dart` define pages and Bindings. Follow these when adding screens or changing DI.
- Feature boundaries: each feature is a self-contained unit: `features/<feature>/views`, `controllers`, and (optional) `repositories` under `lib/data`.
- DI pattern: controllers are created with `Get.put(...)` inside `BindingsBuilder` for each route. Some routes check `Get.isRegistered<T>()` before `Get.put(...)` to avoid re-registration—preserve that when editing bindings.

### Common, repo-specific conventions (follow these exactly)
- Register repositories and controllers only inside route bindings or dedicated initializers. Example: login/register routes ensure `AuthRepository` is registered before `AuthController`.
- Use `GetPage` for all navigation entries and add controllers in the same binding. See `lib/routes/app_pages.dart` for many examples.
- Prefer `const` widget constructors for screens when possible (many screens are `const` already).
- Keep UI in `views/`, logic in `controllers/`, and persistence/fetching in `lib/data/repositories`.

### Build / run / debug (concrete commands)
- Get packages: `flutter pub get` (root: repo folder containing `pubspec.yaml`).
- Run on a device/emulator: `flutter run -d <device-id>` or use IDE run configs.
- Build Android APK: `flutter build apk --release`.
- Build iOS: ensure CocoaPods installed, then `cd ios && pod install && cd .. && flutter build ios` (macOS only).
- Run tests: `flutter test` (there is at least `test/widget_test.dart`).
- Static analysis: `flutter analyze`.

### Firebase & platform notes
- `lib/firebase_options.dart` is the generated firebase config. Don't hand-edit unless you regenerate with FlutterFire CLI.
- `android/app/google-services.json` and `ios/GoogleService-Info.plist` indicate Firebase platforms are configured. When adding Firebase services, ensure gradle and Podfile changes are mirrored.

### Integration points & external dependencies
- Look at `pubspec.yaml` for declared packages. Expect heavy use of `get` (GetX), `firebase_*` packages and Flutter SDK.
- Data flows: UI -> Controller -> Repository -> remote/local data sources. Example: controllers under `lib/features/*/controllers/*` call functions from `lib/data/repositories/*`.

### Quick editing guidelines for PRs
- When adding a screen: create feature folder under `lib/features/<name>/views`, a controller in `controllers/`, add a `GetPage` entry in `lib/routes/app_pages.dart` and add a binding that uses `Get.put(YourController())`.
- If the new screen needs persistent data, add a repository under `lib/data/repositories` and register it in bindings similarly to `AuthRepository` usage.
- Preserve `Get.isRegistered<T>()` checks where they exist to avoid duplicate registration at runtime.

### Files to inspect for examples
- Routing & DI: `lib/routes/app_pages.dart` (bindings examples), `lib/routes/app_routes.dart` (route names).
- Feature pattern: any `lib/features/<feature>/` folder (e.g., `features/home`, `features/authentication`).
- Firebase config: `lib/firebase_options.dart`, `android/app/google-services.json`, `ios/GoogleService-Info.plist`.
- Tests: `test/widget_test.dart`.

If anything above is unclear or you want this expanded (CI, platform-specific build quirks, or example PR checklist), tell me which area to expand and I will update this file.
