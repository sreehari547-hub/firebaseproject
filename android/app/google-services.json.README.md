# google-services.json Setup

## Instructions

1. **Go to Firebase Console**: https://console.firebase.google.com/
2. **Select your project** (or create a new one)
3. **Add Android app**:
   - Click the Android icon or "Add app"
   - Package name: `com.example.firebaseproject`
   - App nickname: (optional)
   - Click "Register app"
4. **Download the file**:
   - Click "Download google-services.json"
   - The file will be automatically downloaded
5. **Place the file**:
   - Move the downloaded `google-services.json` to this folder: `android/app/`
   - Replace this template file with the actual file from Firebase

## Important Notes

- ⚠️ **DO NOT** commit the actual `google-services.json` to version control if it contains sensitive data
- ✅ The template file shows the structure - use the actual file from Firebase Console
- ✅ After placing the file, run `flutter clean` and `flutter pub get`

## File Location

The `google-services.json` file should be located at:
```
android/app/google-services.json
```

## Verification

After adding the file, you can verify it's correct by:
1. Checking the file exists at `android/app/google-services.json`
2. Opening it and verifying it contains your actual Firebase project details
3. Running `flutter run` - the app should connect to Firebase

