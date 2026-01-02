# Fixing Firestore Permission Denied Error

## Problem
Your Firestore security rules are blocking read/write operations. You need to update the rules to allow authenticated users to access the database.

## Solution: Update Firestore Security Rules

### Step 1: Go to Firebase Console
1. Go to https://console.firebase.google.com/
2. Select your project
3. Click on **Firestore Database** in the left menu
4. Click on the **Rules** tab at the top

### Step 2: Update Rules (For Development/Testing)

**Copy and paste these rules:**

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection - users can read any user, but only update their own
    match /users/{userId} {
      allow read: if request.auth != null;
      allow create, update: if request.auth != null && request.auth.uid == userId;
    }
    
    // Pets collection - authenticated users can read all, create/update their own
    match /pets/{petId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.resource.data.ownerId == request.auth.uid;
      allow update, delete: if request.auth != null && resource.data.ownerId == request.auth.uid;
    }
  }
}
```

### Step 3: Publish Rules
1. Click **Publish** button
2. Wait for the rules to deploy (usually takes a few seconds)

## Alternative: Test Mode Rules (Less Secure - For Development Only)

If you want to quickly test without restrictions (ONLY for development):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**⚠️ WARNING:** The test mode rules above allow any authenticated user to read/write all data. Only use this for development/testing!

## Recommended Rules (Production-Ready)

For a more secure setup:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      // Anyone can read user profiles
      allow read: if request.auth != null;
      // Users can only create/update their own profile
      allow create: if request.auth != null && request.auth.uid == userId;
      allow update: if request.auth != null && request.auth.uid == userId;
    }
    
    // Pets collection
    match /pets/{petId} {
      // Authenticated users can read all pets
      allow read: if request.auth != null;
      // Users can create pets with their own ownerId
      allow create: if request.auth != null 
        && request.resource.data.ownerId == request.auth.uid;
      // Only the pet owner can update/delete their pet
      allow update, delete: if request.auth != null 
        && resource.data.ownerId == request.auth.uid;
    }
  }
}
```

## After Updating Rules

1. **Publish** the rules in Firebase Console
2. Wait a few seconds for them to deploy
3. Try your app again - it should work now!

## Verify Rules Are Working

After updating:
- Try registering a new user
- Try uploading a pet
- Try viewing the pets list

All should work if you're logged in!




