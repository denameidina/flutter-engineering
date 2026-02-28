---
name: Theme Palette API Reference
description: Provides the definitive UI Cookbook for accessing generated color extensions (context.color) in your widgets.
references:
  - .agents/rules/atomic_design_and_assets.md
workflows:
  - /morpheme_lite_color2dart
last_verified: 2026-02-23
---

# Skill: Theme Palette API Reference

This skill acts as the definitive UI Cookbook for utilizing the project's generated `BuildContext` color extensions. 

For the CLI instructions on how to actually add new colors to the `color2dart.yaml` file and generate these extensions, run the **`/morpheme_lite_color2dart` workflow**. 

For the mandatory architectural rules explaining the strict enforcement of `context.color` over hardcoded colors, see **Rule 3 (Atomic Design & Assets)**.

## Context
Use this skill when:
- The USER asks "How do I color this button?", "What is the primary color?", or "Apply theme colors."
- You need a reference of all available generated color keys to style an extracted widget.

---

## Generated Color API

Once the `color2dart` workflow has been run, you can access your dynamic theme colors instantly via `context.color.<key>`.

### Available Color Keys

| Key | Type | Usage |
|---|---|---|
| `context.color.primary` | `MaterialColor` | Primary color with swatch (e.g., `primary[500]`) |
| `context.color.primary.shade700` | `Color` | Specific shade (MaterialColor extension) |
| `context.color.secondary` | `Color` | Secondary/accent color |
| `context.color.white` | `Color` | True White (Inverts to `#1E1E1E` in dark mode) |
| `context.color.black` | `Color` | True Black (Inverts to `#FFFFFF` in dark mode) |
| `context.color.grey` | `Color` | Subtle text/borders |
| `context.color.success` | `Color` | Success state |
| `context.color.error` | `Color` | Error state |
| `context.color.warning` | `Color` | Warning state |
| `context.color.info` | `Color` | Info state |
| `context.color.bgSuccess` | `Color` | Success background |
| `context.color.bgError` | `Color` | Error background |
| `context.color.bgWarning` | `Color` | Warning background |
| `context.color.bgInfo` | `Color` | Info background |

---

## Usage Examples

The `context.color` properties automatically adapt between `light` and `dark` mode data structures.

```dart
// Standard Color
Container(color: context.color.primary)

// Primary swatch shade
Container(color: context.color.primary[700])

// Text with theme-aware foreground color
Text('Hello', style: TextStyle(color: context.color.black))

// Semantic Status compositions
Container(
  color: context.color.bgSuccess,
  child: Text('Done', style: TextStyle(color: context.color.success)),
)
```

### No Manual Import Needed

The `context.color` extension is automatically exported via the `MorphemeColorExtension` in the `morpheme_library.dart` barrel file. 
You do **not** need to manually import it into your UI sections — it is available globally anywhere you have a `BuildContext`.
