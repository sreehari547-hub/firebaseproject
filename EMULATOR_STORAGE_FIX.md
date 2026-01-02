# Fixing "INSTALL_FAILED_INSUFFICIENT_STORAGE" Error

## Problem
Your Android emulator doesn't have enough storage space to install the app.

## Solutions (Try in order)

### Solution 1: Free Up Space on Emulator (Quick Fix)

1. Open Android Studio
2. Go to **Tools** → **Device Manager** (or **AVD Manager**)
3. Click the **Play** button (▶️) next to your emulator to start it
4. Once emulator is running:
   - Go to **Settings** → **Storage** in the emulator
   - Check available space
   - Uninstall unused apps if possible
   - Or use the emulator menu: **...** → **Settings** → **Extended Controls** → **Settings** → **Advanced** → **Wipe Data**

### Solution 2: Clean Install (Recommended)

**Option A: Wipe Emulator Data**
1. In Android Studio, go to **Device Manager**
2. Find your emulator (sdk gphone64 x86 64)
3. Click the **▼** dropdown arrow
4. Select **Wipe Data**
5. Confirm the wipe
6. Restart the emulator
7. Try installing again

**Option B: Use Flutter Clean Command**
```bash
flutter clean
flutter pub get
flutter run
```

### Solution 3: Increase Emulator Storage

1. In Android Studio, go to **Device Manager**
2. Click **▼** dropdown next to your emulator
3. Select **Edit** (pencil icon)
4. Click **Show Advanced Settings**
5. Increase **Internal Storage** (try 4096 MB or more)
6. Click **Finish**
7. Wipe data and restart emulator

### Solution 4: Create New Emulator with More Storage

1. In Android Studio, go to **Device Manager**
2. Click **+ Create Device**
3. Choose a device (e.g., Pixel 5)
4. Select a system image (download if needed)
5. Click **Next**
6. In **Advanced Settings**:
   - Set **Internal Storage**: 4096 MB or more
   - Set **SD Card**: 1024 MB or more
7. Click **Finish**
8. Start the new emulator
9. Run your app on the new emulator

### Solution 5: Use Physical Device (Fastest)

1. Enable **Developer Options** on your Android phone:
   - Go to **Settings** → **About Phone**
   - Tap **Build Number** 7 times
2. Enable **USB Debugging**:
   - Go to **Settings** → **Developer Options**
   - Enable **USB Debugging**
3. Connect phone via USB
4. Run: `flutter devices` (to verify)
5. Run: `flutter run` (select your phone)

### Solution 6: Uninstall Old Versions

If you have old versions of your app installed:
```bash
# This will be done automatically by Flutter, but you can also:
flutter run --uninstall-first
```

## Quick Commands

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Run with uninstall first
flutter run --uninstall-first

# List devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

## Recommended Action

**Try Solution 2 (Wipe Data) first** - it's the quickest and usually fixes the issue. If that doesn't work, try Solution 4 (Create New Emulator) with more storage.




