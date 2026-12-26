# WeatherZ

A Flutter weather app (WeatherAPI.com forecasts, search, favorites, and AdMob banner ads) with English, French and Arabic support.

## Setup

1. Install the Flutter SDK (Dart `>=3.3.0`).
2. Copy `.env.example` to `.env` and fill in `WEATHER_API_KEY` and `ADMOB_BANNER_UNIT_ID`.
   `.env` is git-ignored, but it is bundled into the app as an asset, so treat any key in it as public.
3. Run `flutter pub get`, then `flutter run`.

Release signing is optional: place `android/key.properties` (git-ignored) to sign release builds; without it, release builds use the debug key.

## Development

- `flutter analyze` should report no issues.
- `flutter test` runs the unit tests in `test/`.
- Localized strings live in `lib/l10n/*.arb`; the Dart classes are regenerated on `flutter pub get` / build.
- Settings (language and units) are stored as a list in `SharedPreferences`; access them through `settingValue(...)` in `lib/shared/constants/constants.dart`.
