# digital_art_gallery

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Digital Art Gallery 🎨

A Flutter + Firebase based Digital Art Gallery application where users can browse artworks, manage profiles, and explore digital collections.

## Features

* View artworks from Firebase Firestore
* User authentication
* Profile screen
* Favorites section
* Dark Mode support
* Artwork categories
* Firebase Cloud Messaging (FCM)
* Firebase Storage support

---

## Tech Stack

* Flutter
* Dart
* Firebase Authentication
* Cloud Firestore
* Firebase Storage
* Riverpod

---

## Project Setup

### 1. Clone Project

```bash
git clone <your-repository-url>
cd digital_art_gallery
```

---

### 2. Install Dependencies

```bash
flutter pub get
```

---

### 3. Firebase Setup

Create a Firebase project.

Add:

* Android App
* iOS App (optional)
* Web App (optional)

Download Firebase configuration.

### Android

Place:

```text
android/app/google-services.json
```


---




This prevents exposing Firebase credentials publicly.

---

## Run Project

Connect device:

```bash
flutter devices
```

Run:

```bash
flutter run
```

Specific device:

```bash
flutter run -d <device_id>
```

---

## Build APK

```bash
flutter build apk
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## Folder Structure

```text
lib/
 ├── core/
 ├── models/
 ├── providers/
 ├── screens/
 ├── widgets/
 ├── firebase_options.dart
 └── main.dart
```

---

## Developer

Shams Ur Rehman 
App : Digital Art Gallery Project

