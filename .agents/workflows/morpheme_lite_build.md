---
description: How to Build Applications using Morpheme CLI Lite
---

# Build Management Workflow

The `morpheme_lite build` command simplifies multi-platform compilation by wrapping the Flutter build commands and automatically injecting essential `--dart-define` environment configurations from your `morpheme.yaml` flavors.

It automatically handles code obfuscation, debug symbol extraction, and pre-build localization generation.

## Global Options
Before running platform-specific builds, understand the core flags available across all platforms:

- **`-f, --flavor <env>`**: Targets the specific environment (dev, stag, prod). Default is prod.
- **`--[no-]obfuscate`**: Enables code obfuscation directly in the release build. (Defaults to `on`).
- **`--split-debug-info`**: Extracts symbols to minimize app size. (Defaults to `./.symbols/`).
- **`--[no-]l10n`**: Automatically generates the localization `s.dart` files before building to ensure translations are up to date! (Defaults to `on`).
- **`--build-number / --build-name`**: Overrides the pubspec.yaml versioning.

---

## Android Builds (`apk` & `appbundle`)
Compile Android artifacts for internal testing or Play Store releases.

### 1. Build APK (for direct device installation)
```bash
morpheme_lite build apk -f prod --release
```

### 2. Build App Bundle (AAB for Google Play)
```bash
morpheme_lite build appbundle -f stag --release
```

---

## iOS Builds (`ios` & `ipa`)
*Note: Requires macOS host system with Xcode installed.*

### 1. Build iOS App Bundle (for Simulator / debugging)
Creates an unsigned `.app` bundle used primarily for XCode debugging or Simulator deployment.
```bash
morpheme_lite build ios -f dev --debug
```

### 2. Build IPA Archive (for TestFlight / App Store)
Compiles, signs, and packages the iOS ipa.
```bash
# Export using standard app-store distribution
morpheme_lite build ipa -f prod --export-method app-store

# Export using a custom plist
morpheme_lite build ipa -f prod --export-options-plist /path/to/ExportOptions.plist
```

---

## Web Builds (`web`)
Compile the application to run safely in modern web browsers.

```bash
morpheme_lite build web -f prod --web-renderer canvaskit
```
- **`--web-renderer`**: Forces the rendering engine (`auto`, `canvaskit`, `html`).
- Additional flags like `--dart2js-optimization` (Defaults to O4) and `--[no-]source-maps` are natively supported.
