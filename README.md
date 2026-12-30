# Flutter Academy

A Persian, RTL, offline-first Flutter learning academy.

## Current milestone

- Flutter app shell
- Light/dark system themes (hybrid visual direction)
- Home dashboard with learning-path cards
- Bottom navigation: Home, Learning, Practice, Profile

## Requirements

- Flutter SDK (stable)
- Dart SDK included with Flutter
- Android toolchain for Android builds

## Run

```bash
flutter pub get
flutter run
```

## Build Android APK

```bash
flutter build apk --release
```

This repository is an initial UI scaffold. Course content, persistence, subscriptions and interactive exercise evaluation are not implemented yet.

## Cloud build

The included GitHub Actions workflow creates the Android platform folder in CI,
then analyzes the project and builds a release APK. Run it from the Actions tab
with **Build Android APK** (or push to `main`). Download the generated APK from
that workflow run's Artifacts section.
