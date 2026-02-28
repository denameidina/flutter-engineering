---
description: How to Prepare Build Environments using Morpheme CLI Lite
---

# Prebuild Setup Workflow

The `morpheme_lite prebuild` command ensures your platform folders (Android and iOS) are fully configured and synced with the correct Application IDs, provisioning profiles, and Fastlane configurations *before* you run a production or staging compilation.

This step is critical for CI/CD pipelines to ensure the build tools (like Gradle and Xcode) know exactly which flavor they are targeting.

## Step 1: Execute Prebuild for Target Platform

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the prebuild command for either `android` or `ios`, specifying the target flavor.

### Android Prebuild
```bash
morpheme_lite prebuild android -f prod
```
**What it does:**
- Synchronizes the `ANDROID_APPLICATION_ID` from `morpheme.yaml` into the Android build environment.
- Optimizes Gradle configurations for the specified flavor.
- Generates/updates the Fastlane `Appfile` with the correct package names and Play Store service accounts for automated store deployments.

### iOS Prebuild
*(Note: Requires a macOS host system with Xcode installed)*
```bash
morpheme_lite prebuild ios -f stag
```
**What it does:**
- Synchronizes the `IOS_APPLICATION_ID` from `morpheme.yaml` into the iOS project structure.
- Configures the Xcode project signing components (App ID, Team ID).
- Generates/updates the Fastlane `Appfile` connecting to App Store Connect.
- Sets up the `export_options.plist` required for generating valid `.ipa` files later.

## Step 2: Proceed to Build
Once `morpheme_lite prebuild` finishes successfully, your platform directory is perfectly aligned with the desired flavor. 

You can now safely proceed to compile the application using `morpheme_lite build <platform> -f <flavor>` without fear of ID mismatches or signing failures.
