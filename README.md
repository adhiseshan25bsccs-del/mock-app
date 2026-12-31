# Monsoon Ready

Monsoon Ready is a responsive Flutter application for monsoon planning, rainwater
collection estimates, and awareness of weather and flood conditions. It is being
built in the existing Flutter template with Android and web targets.

## Technology

- Flutter and Dart
- Material 3
- HTTP and geolocation foundations
- Shared preferences for local data
- Android and Chrome targets

## Run locally

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
```

For local API configuration, copy `config/app_config.example.json` to
`config/app_config.local.json`, add real provider values, and run:

```powershell
.\run.ps1
```

The local configuration file is ignored by Git. Never commit API keys or credentials.
Until a trusted live provider is configured, the app must present live weather and
alert information as unavailable rather than using fabricated values.

## Verification

```powershell
cd Source-Code
flutter analyze
flutter test
flutter build apk --release
```
