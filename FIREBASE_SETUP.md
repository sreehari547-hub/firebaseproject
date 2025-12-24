# Firebase Setup Guide

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or select an existing project
3. Follow the setup wizard

## Step 2: Add Android App to Firebase

1. In Firebase Console, click the Android icon (or "Add app")
2. Register your app:
   - **Package name**: `com.example.firebaseproject` (or your actual package name)
   - **App nickname**: (optional)
   - **Debug signing certificate SHA-1**: (optional for now)
3. Click "Register app"
4. **Download `google-services.json`**
5. Place the file in: `android/app/google-services.json`

## Step 3: Add iOS App to Firebase (if needed)

1. In Firebase Console, click the iOS icon
2. Register your app with your bundle identifier
3. **Download `GoogleService-Info.plist`**
4. Place the file in: `ios/Runner/GoogleService-Info.plist`

## Step 4: Enable Firebase Services

### Authentication
1. Go to **Authentication** → **Sign-in method**
2. Enable **Email/Password** provider
3. Click "Save"

### Firestore Database
1. Go to **Firestore Database**
2. Click "Create database"
3. Start in **test mode** (for development)
4. Choose a location
5. Click "Enable"

### Firebase Storage
1. Go to **Storage**
2. Click "Get started"
3. Start in **test mode** (for development)
4. Choose a location
5. Click "Done"

## Step 5: Verify Configuration

After adding `google-services.json`:
1. Run `flutter clean`
2. Run `flutter pub get`
3. Run `flutter run`

The app should now connect to Firebase successfully!

## Troubleshooting

- **"Firebase not configured" error**: Make sure `google-services.json` is in `android/app/` folder
- **Build errors**: Run `flutter clean` and rebuild
- **Authentication errors**: Make sure Email/Password is enabled in Firebase Console
- **Firestore errors**: Make sure Firestore is created and rules allow read/write (test mode)

