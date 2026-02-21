# Platform Setup Guide

This Flutter app template requires platform-specific configuration for Android and iOS.

## Prerequisites

1. Flutter SDK installed (3.5.0+)
2. Android Studio / Xcode installed
3. Proper Flutter development environment set up

## Initial Setup

### 1. Initialize Platform Directories

Run the following command to generate the Android and iOS directories:

```bash
flutter create --org com.pomodoro --project-name pomodoro_app .
```

### 2. Android Configuration

#### Permissions (AndroidManifest.xml)

Add the following permissions to `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest>
    <!-- Notification permission for Android 13+ -->
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
    <!-- Wake lock for keeping screen on (optional) -->
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    <!-- Vibration for haptic feedback -->
    <uses-permission android:name="android.permission.VIBRATE" />

    <application ...>
        ...
    </application>
</manifest>
```

#### Gradle Configuration

Update minimum SDK in `android/app/build.gradle`:

```gradle
android {
    defaultConfig {
        minSdkVersion 21  // Required for flutter_local_notifications
        targetSdkVersion 34
    }
}
```

### 3. iOS Configuration

#### Permissions (Info.plist)

Add to `ios/Runner/Info.plist`:

```xml
<key>UIBackgroundModes</key>
<array>
    <string>audio</string>
    <string>processing</string>
</array>

<key>NSUserNotificationAlertStyle</key>
<string>alert</string>
```

#### Podfile

Ensure your Podfile has the minimum iOS version set:

```ruby
platform :ios, '12.0'  # Minimum for flutter_local_notifications
```

Then run:
```bash
cd ios && pod install && cd ..
```

## Post-Setup Steps

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate Code

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run the App

```bash
flutter run
```

## Asset Setup

### Audio Files

Place your audio files in `assets/audio/`:
- `notification.mp3` - Timer complete notification
- `work_complete.mp3` - Work session complete
- `break_complete.mp3` - Break session complete

Update `pubspec.yaml` to include audio assets if they're actual files (currently using gitkeep).

### Images

Place app images in `assets/images/`:
- `logo.png` - App logo
- Onboarding images

## Testing

### Run Tests

```bash
flutter test
```

### Run with Coverage

```bash
flutter test --coverage
```

## Building

### Android APK

```bash
flutter build apk --release
```

### Android App Bundle

```bash
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

## Troubleshooting

### Build Runner Issues

If code generation fails:
```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### iOS Build Issues

If iOS build fails:
```bash
cd ios
pod install
cd ..
flutter clean
flutter pub get
```

### Notification Issues

For notifications to work properly:
1. Android: Request notification permission at runtime
2. iOS: Enable capabilities in Xcode (Background Modes, Push Notifications)
