---
description: How to Generate Theme Colors using Morpheme CLI Lite
---

# Color Generation Workflow

The `morpheme_lite color2dart` command automates the creation of a unified design system within your application. By defining your color palettes in a single YAML file, the CLI generates Dart classes (`morpheme_colors.dart` and `morpheme_themes.dart`) that handle light mode, dark mode, and any custom themes automatically.

## Step 1: Define Colors in YAML
Your color palette is centralized in the `color2dart/color2dart.yaml` file.

1. Open `color2dart/color2dart.yaml`.
2. The top-level keys define your theme names (e.g., `light`, `dark`, or a custom name like `bluey`). 
3. Under each theme, specify the `brightness` and the `colors`. Ensure the **color key names are exactly the same** across the different themes. This guarantees that calling `context.color.primary` automatically retrieves the correct color depending on the active theme.

```yaml
# Example color2dart.yaml
light:
  brightness: light
  colors:
    primary:
      primary: "#28A0F6"
      swatch:
        500: "#28A0F6"
    background: "#FFFFFF"
    text: "#000000"

dark:
  brightness: dark
  colors:
    primary:
      primary: "#28A0F6"
      swatch:
        500: "#28A0F6"
    background: "#121212"
    text: "#FFFFFF"
    
bluey:
  brightness: light
  colors:
    primary:
      primary: "#0000FF"
      swatch:
        500: "#0000FF"
    background: "#F0F8FF"
    text: "#00008B"
```

## Step 2: Run the Generator
Once your color design tokens are defined:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite color2dart
```

## Step 3: Utilize Generated Themes
**Result**: The CLI reads the YAML file and generates two critical files (typically in your `lib/core/` or `lib/themes/` directory):
- `morpheme_colors.dart`: Contains the raw color definitions.
- `morpheme_themes.dart`: Contains the `ThemeData` configurations bridging your colors to the Flutter Material Theme context.

> [!NOTE] 
> **Theme Preservation**: The generator *only* updates or adds the themes explicitly listed in the `color2dart.yaml`. If you previously generated a `light` theme and later run `morpheme_lite color2dart` on a YAML file that only contains a `bluey` theme, the existing `light` theme **will not be deleted**. This gives developers full control to preserve manual themes or split configurations.

You can now easily swap themes or use them directly in UI pages. Because the keys match in the YAML, your widgets instantly support the correct modes:
```dart
// The color automatically switches based on the active MorphemeTheme
Container(
  color: context.color.primary,
  child: Text(
    'Hello World',
    style: TextStyle(color: context.color.text),
  ),
)
```
