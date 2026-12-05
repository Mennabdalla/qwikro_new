# Qwikro (Personal Driver flow)

Flutter driver app: splash → auth → home / orders / trip / earnings / insights / profile
(29 screens, bottom-nav shell, mock data layer).

## First-time setup

Requires **Flutter 3.27+** (Dart 3.6+).

    ./tool/setup.sh        # macOS / Linux / Git Bash

or manually (keeps `lib/` and `pubspec.yaml`):

    flutter create . --project-name qwikro --org com.qwikro --platforms=android,ios
    flutter pub get

> Android release builds: add `<uses-permission android:name="android.permission.INTERNET"/>`
> to `android/app/src/main/AndroidManifest.xml` (the setup script does this). It is needed
> because `google_fonts` downloads Inter at runtime. To work offline, bundle the font files
> under `assets/fonts/` and set `GoogleFonts.config.allowRuntimeFetching = false`.

## Run / test

    flutter run
    flutter test

## Structure

    lib/
      main.dart            app entry
      router/              go_router config + page transition
      theme/               colors, text styles, ThemeData
      models/              Order, LedgerEntry
      data/                DriverRepository (interface) + MockDriverRepository
      widgets/             shared UI (buttons, cards, shell, logo, shimmer...)
      screens/             auth, splash, home, orders, trip, earnings, insights, profile

## Notes

- All data comes from `MockDriverRepository`. To go live, implement `DriverRepository`
  against your API and replace the `driverRepo` instance in `data/driver_repository.dart`.
- Lists (Home, Orders) refresh through `driverRepo.changes`.
- Optional Lottie files (falls back to built-in animations if missing):
  `assets/lottie/success.json`, `assets/lottie/empty.json`.
- Not implemented yet: Business Driver flow, real auth, real maps, and the Language/Theme
  toggles in Settings (they are visual only).
