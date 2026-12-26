<div align="center">

# Clarity Hub

**A clean, cross-platform Flutter notes app with Firebase Authentication and local persistence.**

![Flutter](https://img.shields.io/badge/Flutter-Material%203-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.13.7-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth-FFCA28?logo=firebase&logoColor=black)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web-4CAF50)

</div>

---

## Overview

**Clarity Hub** (`notesapp`) is a lightweight note-taking application built with Flutter and Material 3, styled with a distinct warm gold accent palette. It handles user authentication through Firebase (Email/Password and Google Sign-In) and stores notes locally on the device using `SharedPreferences` in a clean 2-column grid layout.

---

## Features

### Authentication
- **Reactive Auth Routing** — Listens to `FirebaseAuth.instance.authStateChanges()` to automatically navigate between the login screen and home screen.
- **Email & Password** — Create an account (with optional username saved to the user's display name) or sign in with inline password visibility toggle and loading states.
- **Google Sign-In** — Supports both **Web** (via Firebase popup) and **Android / iOS** (via `google_sign_in` v7 credential flow).
- **Account Dialog & Sign Out** — View your display name and email from the home screen header and sign out cleanly from both Google Sign-In and Firebase Auth.
- **User Feedback** — Clear `SnackBar` notifications for validation and authentication errors.

### Notes Management
- **Create Notes** — Add new notes with a title, multi-line body content, unique ID, and creation timestamp.
- **Edit Notes** — Tap any note card to open and update it while preserving its original ID and creation date.
- **Delete Notes** — Remove notes directly from their card on the grid.
- **2-Column Grid & Empty State** — Displays saved notes in a card grid with date stamps, and shows a friendly illustrated empty state when you have no notes yet.
- **Local Persistence** — Automatically serializes notes as JSON and persists them via `SharedPreferences`.

---

## Tech Stack

| Category | Package / Tool | Version | Purpose |
| :--- | :--- | :--- | :--- |
| **Framework** | Flutter (Material 3) | SDK `^3.13.7` | Cross-platform UI |
| **Auth** | `firebase_core` | `^5.2.0` | Firebase initialization |
| **Auth** | `firebase_auth` | `^7.1.0` | Email/password & federated auth |
| **Auth** | `google_sign_in` | `^7.2.0` | Native Google Sign-In (Android/iOS) |
| **Storage** | `shared_preferences` | `^2.5.6` | Local JSON persistence for notes |
| **Typography** | `google_fonts` | `^9.0.0` | `Lato` display typography |
| **Icons** | `font_awesome_flutter` | `^11.0.0` | Social sign-in icons |
| **Linting** | `flutter_lints` | `^6.0.0` | Recommended Dart/Flutter lint rules |

---

## Project Structure

```text
notesapp/
├── Assets/
│   └── pngtree-yellow-magnifying-glass-chalk-line-art-png-image_10123161.png
├── android/                  # Android platform configuration
├── ios/                      # iOS platform configuration
├── web/                      # Web platform configuration
├── lib/
│   ├── Models/
│   │   └── note.dart         # Note model with JSON serialization
│   ├── Screens/
│   │   ├── loginpage.dart    # Email/password & Google Sign-In UI + auth logic
│   │   ├── homepage.dart     # Notes grid, account dialog, local storage
│   │   └── newnotepage.dart  # Note creation and editing screen
│   ├── firebase_options.dart # Generated FlutterFire platform options
│   └── main.dart             # App entry point, Firebase init, auth gate
├── test/
│   └── widget_test.dart      # Default Flutter smoke test
├── firebase.json             # FlutterFire configuration mapping
└── pubspec.yaml              # Dependencies and asset declarations
```

---

## Data Model

Each note is serialized to JSON and stored as a list under the `'notes'` key in `SharedPreferences`:

```json
{
  "id": 1735236000000000,
  "title": "Meeting Notes",
  "content": "Finalize roadmap and assign milestones.",
  "createdDate": "2026-12-26T18:00:00.000"
}
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.13.7`)
- Android Studio / Xcode / Chrome (depending on your target platform)
- A [Firebase](https://console.firebase.google.com/) project (required if you want to connect your own backend)

### 1. Clone the repository

```bash
git clone https://github.com/Ranveer1332/notesapp.git
cd notesapp
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure Firebase (for your own instance)

This repository includes Firebase configuration targeting Android, iOS, and Web. If you fork or adapt this project, point it to your own Firebase project:

1. Create a Firebase project in the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Authentication** sign-in providers:
   - **Email/Password**
   - **Google**
3. Install and run the [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/) to regenerate platform configs:

   ```bash
   flutterfire configure
   ```

   This updates:
   - `lib/firebase_options.dart`
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
   - `firebase.json`

4. **Google Sign-In platform setup:**
   - **Android:** Add your debug/release SHA-1 (and SHA-256) fingerprints in Firebase Project Settings.
   - **iOS:** Ensure the reversed client ID from `ios/Runner/GoogleService-Info.plist` is registered under `CFBundleURLTypes` in `ios/Runner/Info.plist`.
   - **Web:** Add your local/deployed domain under **Authentication → Settings → Authorized domains** in Firebase Console.

> **Note for Linux builds:** The asset folder is currently named `Assets/` while `pubspec.yaml` and `homepage.dart` reference `assets/`. On case-sensitive filesystems, rename `Assets/` to `assets/` or update the paths to match.

### 4. Run the app

```bash
# Run on a connected device or emulator
flutter run

# Or target a specific platform
flutter run -d chrome    # Web
flutter run -d android   # Android
flutter run -d ios       # iOS (macOS only)
```

---

## Screenshots

<!-- Add your app screenshots here once uploaded to the repo (e.g., docs/screenshots/). -->
> Screenshots coming soon. To add them, place images in `docs/screenshots/` and link them here in a table.

---

## Roadmap

Several UI elements are already laid out and ready to be wired up next:

- [ ] Cloud note syncing (e.g., Cloud Firestore) scoped per authenticated user
- [ ] Live search filtering from the **Search Notes** bar
- [ ] Sorting notes by **Date Modified** / **Date Created** and ascending/descending order
- [ ] Note **Tags** creation, display, and filtering
- [ ] **Facebook** sign-in integration
- [ ] Reading mode view in the note editor
- [ ] Replace the default counter test in `test/widget_test.dart` with widget and unit tests for `Note`, `Loginpage`, and `Homepage`

---

## Contributing

Contributions, issues, and feature requests are welcome!

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m "feat: add your feature"`)
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a Pull Request

---

## License

No license file is currently included in this repository. All rights are reserved by the author unless a license is added.
