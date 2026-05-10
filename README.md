# task_manager_app

This is a simple Task Manager mobile application developed using Flutter and Firebase.  
The app allows users to create and manage their daily tasks with authentication and cloud database support.

## Features

- User Signup and Login using Firebase Authentication
- Add new tasks
- Edit existing tasks
- Delete tasks
- Mark tasks as completed
- User-specific task storage
- Motivational quote API integration
- Clean and responsive UI
- Real-time Firestore database updates

---

## Technologies Used

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- REST API
- Android Studio

---

## Project Structure

```text
lib/
├── models/
├── screens/
├── services/
├── widgets/
└── main.dart
```

---

## Firebase Setup

1. Create a Firebase project from Firebase Console.
2. Add Android app to Firebase.
3. Download `google-services.json`.
4. Paste the file inside:

```text
android/app/
```

5. Enable:
   - Email/Password Authentication
   - Cloud Firestore Database

---

## How to Run the Project

### Step 1

Clone the repository:

```bash
git clone YOUR_GITHUB_LINK
```

### Step 2

Open the project folder:

```bash
cd task_manager_app
```

### Step 3

Install dependencies:

```bash
flutter pub get
```

### Step 4

Run the app:

```bash
flutter run
```

---

## APK Build

To generate APK file:

```bash
flutter build apk --release
```

APK location:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## REST API Used

The app uses ZenQuotes API to fetch motivational quotes.

API:
https://zenquotes.io/api/random

---

## Screenshots

(Add screenshots here)

---

## Demo Video

(Add demo video link here)

---

## Author

Ritesh Bhosale
