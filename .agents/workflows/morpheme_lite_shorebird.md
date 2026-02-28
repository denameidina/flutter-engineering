---
description: How to Manage OTA Updates using Shorebird and Morpheme CLI Lite
---

# Shorebird (Over-The-Air Update) Workflow

Shorebird Code Push is a tool that allows you to instantly deploy Dart code updates directly to your users' devices over-the-air (OTA), bypassing the lengthy App Store and Play Store review processes.

The `morpheme_lite shorebird` command wraps the Shorebird CLI, ensuring that all Code Push actions inherit your project's custom `--dart-define` flavors and obfuscation rules perfectly.

## 1. Creating a New Initial Release
Before you can push OTA patches, you must create a baseline "Release" to distribute to the stores.

**Command Structure:**
```bash
morpheme_lite shorebird release <platform> -f <flavor>
```

**Android Examples:**
Create an App Bundle for Play Store distribution:
```bash
morpheme_lite shorebird release appbundle -f prod
```
Create a direct APK for device installation:
```bash
morpheme_lite shorebird release apk -f stag
```

**iOS Examples:** (Requires macOS)
Create an IPA for TestFlight/App Store:
```bash
morpheme_lite shorebird release ipa -f prod --export-method app-store
```

## 2. Deploying a Code Patch (OTA Update)
Once your "Release" version is in the hands of users, use the `patch` command to push instant Dart-code bug fixes and UI updates to them.

> [!NOTE]
> Patches can only modify Dart code (`lib/`). Assets, MethodChannels, or native Swift/Kotlin changes require a full new Store Release.

**Command Structure:**
```bash
morpheme_lite shorebird patch <platform> -f <flavor>
```

**Deploy Android Patch:**
```bash
morpheme_lite shorebird patch android -f prod
```

**Deploy iOS Patch:** (Requires macOS)
```bash
morpheme_lite shorebird patch ios -f prod
```

## Behind the Scenes
By wrapping Shorebird inside `morpheme_lite`, the CLI automatically guarantees that your patches are compiled using the exact same Flavor configurations, hidden variables (`BASE_URL`, `APP_NAME`), and localization states as the base release. This prevents scenarios where a patch breaks the app because it was accidentally compiled without the proper environment variables.
