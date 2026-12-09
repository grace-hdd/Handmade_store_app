# GH Handmade Accessories App

A small Flutter store app. Users sign in with Google, browse products loaded from the internet, save their favorites, and talk with other shoppers in a live community chat.

## Features

- **Sign in with Google** (Firebase Auth). The user's profile is saved in Firestore (`users/{uid}`).
- **Products from the internet**: handmade jewelry and beaded bags, loaded from [`products.json`](products.json) on GitHub. The app shows a loader while they load, and an error message with a Retry button if loading fails.
- **Favorites**: each user's favorites are saved in Firestore (`users/{uid}/favorites`).
- **Live community chat**: messages are stored in Firestore (`chat`) and show up for everyone in real time.

## Screens

1. **Login**: Google sign-in button
2. **Home**: list of products
3. **Product Detail**: product info and an add/remove favorite button
4. **Favorites**: the user's saved products
5. **Community Chat**: live chat for all users

## How it is built

| Folder | What's inside |
| --- | --- |
| `lib/models/` | Dart classes for the app's data: `Product`, `AppUser`, `ChatMessage` |
| `lib/services/` | `ProductApi` (HTTP), `AuthService` (Google sign-in), `FirestoreService` (Firestore) |
| `lib/providers/` | Riverpod providers that manage the app's data |
| `lib/screens/` | The app's screens |
| `test/` | Model tests and Home screen widget tests (loading, error, data) |

Packages: `flutter_riverpod`, `http`, `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in`.

## Setup

1. Create a Firebase project and turn on **Google** sign-in (Authentication) and **Cloud Firestore**.
2. Connect the app to Firebase. In the Firebase console, add a **Web app** (`</>` icon), copy the `firebaseConfig` values it shows, and put them into [`lib/firebase_options.dart`](lib/firebase_options.dart). This project is already set up this way for the web.
3. Run the app in the browser:
   ```bash
   flutter pub get
   flutter run -d web-server --web-port 8080 --web-hostname 0.0.0.0 --release
   ```
   Wait until the terminal says `lib/main.dart is being served at http://0.0.0.0:8080`, then open **http://localhost:8080** in Chrome. If an old version shows, press **Ctrl+Shift+R**.

   > **Note (WSL):** plain `flutter run` fails with "Failed to launch browser" because it can't open Windows Chrome from WSL. Use the command above instead.

## Tests

```bash
flutter test
```

## Photo credits

Product photos are from [Wikimedia Commons](https://commons.wikimedia.org) and are stored in [`images/`](images/):

| Photo | Author | License |
| --- | --- | --- |
| turquoise-necklace.jpg | Webbaliah / Jason | CC BY-SA 2.0 |
| pearl-drop-earrings.jpg | Ian Rosenberg Jeweller | CC BY-SA 4.0 |
| pink-beaded-anklet.jpg | Ccfashion16 | CC BY-SA 3.0 |
| loom-bead-bracelet.jpg | Adrian Pingstone | Public domain |
| evil-eye-bracelet.png | AIDEPCUL | CC BY 4.0 |
| red-bead-bracelet.png | AIDEPCUL | CC BY 4.0 |
| pearl-beaded-clutch.jpg | Bongoramsey | CC BY-SA 3.0 |
| crested-crane-handbag.jpg | Nabunje Leticia | CC BY-SA 4.0 |
| rose-garden-pouch.jpg | Cleveland Museum of Art | CC0 |
| floral-drawstring-bag.jpg | DPLA | Public domain |
