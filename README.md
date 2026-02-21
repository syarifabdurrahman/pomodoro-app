# Pomodoro App

A production-ready Pomodoro Timer app built with Flutter.

## Features

- 🍅 Customizable Pomodoro timer (work, short break, long break)
- 🎨 Material 3 design with light/dark theme support
- 🌍 Multi-language support (English, Spanish, French)
- 📊 Session statistics and history
- 🔔 Local notifications
- 🔊 Custom notification sounds
- 💾 Persistent settings storage

## Tech Stack

- **State Management**: Riverpod
- **Navigation**: Auto Route
- **Storage**: SharedPreferences, Hive
- **Notifications**: flutter_local_notifications
- **Audio**: just_audio
- **Theming**: Material 3

## Getting Started

### Prerequisites

- Flutter SDK (>=3.5.0)
- Dart SDK (>=3.5.0)

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run code generation:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/           # Core utilities, theming, routing
├── features/       # Feature modules (timer, settings, statistics)
├── shared/         # Shared providers and services
└── main.dart       # App entry point
```

## Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## Build

```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release
```

## License

MIT License
