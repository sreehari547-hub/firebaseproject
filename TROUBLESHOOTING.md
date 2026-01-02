# Troubleshooting "Registration Failed" Error

## Common Causes and Solutions

### 1. Firebase Authentication Not Enabled ⚠️ (MOST COMMON)

**Error:** "Email/Password authentication is not enabled"

**Solution:**
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Go to **Authentication** → **Sign-in method**
4. Click on **Email/Password**
5. Enable **Email/Password** (toggle it ON)
6. Click **Save**
7. Try registering again

### 2. Invalid Firebase Configuration

**Error:** "Registration failed: [error code]"

**Solution:**
1. Make sure you have downloaded the **real** `google-services.json` from Firebase Console
2. Place it in: `android/app/google-services.json`
3. The placeholder file won't work - you need your actual Firebase project credentials
4. Run:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

### 3. Network Issues

**Error:** "Network error. Please check your internet connection."

**Solution:**
- Check your internet connection
- Make sure your device/emulator has internet access
- Try again

### 4. Email Already Exists

**Error:** "An account already exists for that email."

**Solution:**
- Use a different email address
- Or try logging in instead of registering

### 5. Weak Password

**Error:** "The password provided is too weak."

**Solution:**
- Use a password with at least 6 characters
- Include letters and numbers for better security

## Step-by-Step Firebase Setup

### Complete Setup Checklist:

- [ ] Created Firebase project at https://console.firebase.google.com/
- [ ] Added Android app with package name: `com.example.firebaseproject`
- [ ] Downloaded `google-services.json` from Firebase Console
- [ ] Placed `google-services.json` in `android/app/` folder
- [ ] Enabled **Authentication** → **Email/Password** in Firebase Console
- [ ] Created **Firestore Database** (test mode is fine for development)
- [ ] Enabled **Firebase Storage**
- [ ] Ran `flutter clean` and `flutter pub get`
- [ ] Restarted the app

## Verify Your Setup

After setup, you should see:
- ✅ App loads without Firebase error screen
- ✅ Registration form works
- ✅ Login form works
- ✅ Can view pets list (even if empty)
- ✅ Can upload pets (if logged in)

## Still Having Issues?

Check the error message in the app - it will now show more specific details about what went wrong. The error message will help identify the exact issue.







