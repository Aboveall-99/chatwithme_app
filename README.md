# ChatWithMe

A Flutter group chat app backed by Firebase.

## Screenshots

| Welcome | Register | Sign In | Group Chat |
|---|---|---|---|
| ![Welcome](screenshots/welcome.gif) | ![Register](screenshots/register.png) | ![Sign In](screenshots/sign-in.png) | ![Group Chat](screenshots/group-chat.png) |

## Features

- Account registration and sign-in with Firebase Authentication
- Real-time group chat with Cloud Firestore
- Sign out from the chat screen
- Animated welcome screen

## Getting Started

1. Create a project in the [Firebase console](https://console.firebase.google.com/).
2. Enable **Email/Password** sign-in and create a Cloud Firestore database.
3. Add your own `google-services.json` to `android/app/`.
4. Run `flutter pub get`, then `flutter run`.
