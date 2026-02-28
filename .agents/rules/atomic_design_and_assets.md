---
description: Ensure UI components follow atomic design and utilize generated assets/colors.
priority: Medium
---

# Rule 3: Atomic Design & Assets Enforcement

When the user asks you to implement UI components or design screens within the `morpheme-flutter-lite` project, you MUST adhere to the Atomic Design structure and STRICTLY utilize the CLI-generated constant files for styling.

## Component Structuring

### 1. Atomic Design (`lib/core/components/`)
Any UI component that is reusable across multiple pages (`Buttons`, `TextInputs`, `Cards`, `Dialogs`) MUST be placed inside the global `lib/core/components/` directory following the hierarchy:
- **Atoms**: Basic tags. MUST use the prefix `atom_` (e.g., `atom_button.dart`, `AtomButton`, `atom_text.dart`). Ex: `lib/core/components/atom/button/...`
- **Molecules**: Groups of atoms bonded together. MUST use the prefix `molecule_` (e.g., A Search form with an input atom and a button atom).
- **Organisms**: Complex UI components forming distinct sections. MUST use the prefix `organism_` (e.g., `organism_navigation_header.dart`).
- **Templates**: Page-level skeletons that place organisms into an layout structure. MUST use the prefix `template_`.

If a widget is hyper-specific to *one single* page and will never be reused, it is acceptable to place it without a prefix inside `lib/features/{feature}/presentation/widgets/`. Otherwise, promote it to `lib/core/components/` and apply the atomic prefix.

## Styling & Assets

### 2. Colors (`morpheme_lite color2dart`)
- **NEVER** use hardcoded hex values (e.g., `Color(0xFF28A0F6)` or `Colors.blue`).
- **ALWAYS** use the BuildContext extension `context.color` to retrieve colors logically.
- **Example**: `Container(color: context.color.primary)`
- **Exception**: If you need an entirely new color, document it in `color2dart/color2dart.yaml` and instruct the user to run `morpheme_lite color2dart`.

### 3. Strings & Localization (`morpheme_lite l10n`)
- **NEVER** hardcode raw strings in the UI (e.g., `Text('Welcome Back!')`).
- **ALWAYS** use the generated `S.of(context)` extension via `context.s`.
- **Example**: `Text(context.s.welcomeBack)`
- **Exception**: If a key does not exist, add it to the `.arb` files inside `assets/l10n/` first.

### 4. Images & Icons (`morpheme_lite assets`)
- **NEVER** type out raw asset paths (e.g., `Image.asset('assets/images/logo.png')`).
- **ALWAYS** use the strongly-typed generated constants from `lib/core/assets/`.
- **Example**: `Image.asset(MorphemeImages.logo)` or `Icon(MorphemeIcons.back)`
- **Exception**: Ensure the asset exists in `pubspec.yaml` under `assets:` first before invoking it.
