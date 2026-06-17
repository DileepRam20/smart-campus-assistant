#  Smart Campus Assistant

A Flutter-based mobile application designed to simplify campus life for students by providing essential academic and campus services in one unified platform.

---

##  Overview

Smart Campus Assistant is a cross-platform mobile app built with Flutter and powered by Firebase. It serves as a one-stop solution for students to access academic resources, campus services, and real-time information — all from their smartphones.

---

##  Features

-  **User Authentication** — Secure student login and registration via Firebase Auth
-  **Academic Services** — Access to schedules, notices, and academic resources
-  **Campus Information** — Key campus details available at a glance
-  **Real-time Data** — Live updates using Cloud Firestore
-  **Cross-platform** — Runs on Android, iOS, Web, Windows, macOS, and Linux

---

##  Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart) |
| Authentication | Firebase Auth |
| Database | Cloud Firestore |
| Backend | Firebase |
| State Management | Flutter built-in |

---

##  Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  firebase_core: ^3.15.2
  firebase_auth: ^5.6.2
  cloud_firestore: ^5.6.11
```

---

##  Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.12.1`)
- [Firebase CLI](https://firebase.google.com/docs/cli)
- Android Studio / VS Code with Flutter & Dart plugins
- A Firebase project (see setup below)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/DileepRam20/smart-campus-assistant.git
   cd smart-campus-assistant
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up Firebase**
   - Go to [Firebase Console](https://console.firebase.google.com/) and create a project
   - Enable **Authentication** (Email/Password) and **Cloud Firestore**
   - Run the FlutterFire CLI to configure:
     ```bash
     dart pub global activate flutterfire_cli
     flutterfire configure
     ```
   - This generates the `firebase_options.dart` file automatically

4. **Run the app**
   ```bash
   flutter run
   ```

---

##  Project Structure

```
smart-campus-assistant/
├── lib/                    # Dart source code
│   └── main.dart           # App entry point
├── android/                # Android platform files
├── ios/                    # iOS platform files
├── web/                    # Web platform files
├── windows/                # Windows platform files
├── macos/                  # macOS platform files
├── linux/                  # Linux platform files
├── test/                   # Unit & widget tests
├── pubspec.yaml            # Project dependencies
└── firebase.json           # Firebase configuration
```

---

##  Firebase Configuration

Make sure your Firebase project has the following services enabled:

- **Firebase Authentication** — for user sign-in/sign-up
- **Cloud Firestore** — for storing and syncing campus data in real-time

After running `flutterfire configure`, a `lib/firebase_options.dart` file will be generated. Initialize Firebase in `main.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

---

##  Running Tests

```bash
flutter test
```

---

##  Building for Release

**Android APK:**
```bash
flutter build apk --release
```

**iOS (requires macOS + Xcode):**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web
```

---

##  Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a new branch: `git checkout -b feature/your-feature-name`
3. Commit your changes: `git commit -m 'Add some feature'`
4. Push to the branch: `git push origin feature/your-feature-name`
5. Open a Pull Request

---

##  License

This project is currently unlicensed. Feel free to reach out to the author for usage permissions.

---

##  Author

**DileepRam20**
- GitHub: [@DileepRam20](https://github.com/DileepRam20)

---

##  Flutter Resources

New to Flutter? Here are some helpful links:

- [Flutter Documentation](https://docs.flutter.dev/)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Pub.dev packages](https://pub.dev/)
