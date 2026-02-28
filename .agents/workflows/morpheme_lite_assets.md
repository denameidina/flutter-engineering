---
description: How to Generate Assets using Morpheme CLI Lite
---

# Assets Generation Workflow

Follow these steps to generate strongly-typed string constants for your project's assets using Morpheme Flutter Lite. This workflow prevents typo errors by ensuring developers reference a constant variable instead of raw string paths.

## Step 1: Register Assets in Pubspec
Before executing the command, the CLI will look at your `pubspec.yaml` to detect what assets exist.

1. Add your image, font, or illustration files into your project's `assets/` directory.
2. Ensure they are correctly declared under the `flutter: assets:` block in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
```

## Step 2: Run the Asset Generator
Once your assets are configured:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite assets
```

## Step 3: Utilize Generated Constants
**Result**: The CLI will read the declared assets in your `pubspec.yaml`, iterate through the `assets/` directory, and generate dart classes (usually inside `lib/core/assets/`) mapping directly to your files.

For example, instead of writing:
```dart
Image.asset('assets/images/logo.png')
```
You can safely rely on the generated string constants to avoid runtime errors or typos:
```dart
Image.asset(MorphemeImages.logo)
```
*(The exact generated class name might vary depending on the folder, e.g., `MorphemeImages`, `MorphemeIcons`, `MorphemeIllustrations`)*.
