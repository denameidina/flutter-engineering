---
name: UI Component Extraction and Refactoring
description: Refactors monolithic Page files into clean Section widgets and atomic components following Atomic Design, theming, and localization rules.
references:
  - .agents/rules/atomic_design_and_assets.md
  - .agents/rules/page_widget_layouting.md
  - .agents/rules/localization_enforcement.md
last_verified: 2026-02-23
---

# Skill: UI Component Extraction

This skill governs tearing down large, monolithic Page files into clean architecture — splitting into Sections, utilizing Morpheme atomic components, enforcing theming, and applying localization.

For the mandatory architectural rules explaining the "Why" (such as atom/molecule prefix definitions or when to use Skeletonizers), you **MUST** adhere to **Rule 3 (Atomic Design)**, **Rule 8 (Localization)**, and **Rule 11 (Page Layouting)**.

## Context
Use this skill when:
- The USER asks "Clean up", "Refactor", or "Organize" an existing presentation file.
- A Page has hundreds of lines in its `build` method.
- Widgets need to be promoted from local files into `lib/core/components/`.

---

## Step 1: Identify and Extract Sections

Read the monolithic Page file and identify distinct visual blocks. Each block MUST be extracted into a `_section.dart` inside the local `widgets/` folder.

```
Original Page (monolithic)
├── Header area          → widgets/header_section.dart
├── Form fields          → widgets/form_section.dart
├── Content list         → widgets/content_section.dart
└── Bottom action bar    → widgets/action_section.dart
```

### Extraction Example

Pull the raw Flutter widget tree inside the Page out into its own `StatelessWidget`. It should read its own state dependencies directly via `context.select/watch`, rather than accepting them as constructor arguments.

```dart
// widgets/profile_header_section.dart
class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Dependency read locally
    final profile = context.select(
      (ProfileCubit cubit) => cubit.state.profile,
    );

    if (profile == null) return const SizedBox.shrink();

    // 2. Pure Atomic UI components
    return Column(
      children: [
        AtomCachedNetworkImage(imageUrl: profile.avatar ?? ''),
        AtomSpacing.vertical8(),
        AtomText.headlineMedium(profile.name),
        AtomText.bodyMedium(
          profile.email,
          style: TextStyle(color: context.color.onSurfaceVariant),
        ),
      ],
    );
  }
}
```

*For how to reconstruct the root Page using these extracted Sections, see Rule 11.*

---

## Step 2: Replace with Atomic Components

Scan the newly extracted Sections and replace raw Flutter material widgets with the project's exact atomic equivalents:

| Raw Flutter | Replace with | Location |
|---|---|---|
| `ElevatedButton` | `AtomButton.elevated(...)` | `atoms/atom_button.dart` |
| `TextFormField` | `MoleculeTextField(...)` | `atoms/atom_text_field.dart` |
| `Text(...)` | `AtomText.bodyMedium(...)` | `atoms/atom_text.dart` |
| `Image.asset(...)` | `AtomImage(...)` | `atoms/atom_image.dart` |
| `Image.network(...)` | `AtomCachedNetworkImage(...)` | `atoms/atom_cached_network_image.dart` |
| `CircularProgressIndicator` | `AtomCircularLoading()` | `atoms/atom_circular_loading.dart` |
| `RefreshIndicator` | `AtomRefreshIndicator(...)` | `atoms/atom_refresh_indicator.dart` |
| `SizedBox(height: 16)` | `AtomSpacing.vertical16()` | `atoms/atom_spacing.dart` |
| `SizedBox(width: 16)` | `AtomSpacing.horizontal16()` | `atoms/atom_spacing.dart` |

*For instructions on when a local widget should be promoted into a global Atom/Molecule, see Rule 3 §1.*

---

## Extraction Checklist

Execute these checks step-by-step when tearing down a page:

| Check | Action |
|---|---|
| Page `build()` > 100 lines | Split into `_section.dart` widgets |
| Raw `ElevatedButton`, `TextFormField` | Replace with `AtomButton`, `MoleculeTextField` |
| `SizedBox(height/width: N)` | Replace with `AtomSpacing.verticalN()` / `.horizontalN()` |
| Hardcoded hex colors (`Color(0xFF)`) | Replace with `context.color.X` |
| Hardcoded strings (`'Submit'`) | Replace with `context.s.X` (update `.arb` if missing) |
| Hardcoded asset paths (`assets/logo.png`) | Replace with `MorphemeImages.X` / `MorphemeIcons.X` |
| Data passed via constructor | Refactor to `context.select((Cubit c) => c.state.X)` inline |
| `context.watch<Bloc>` at Section root | Refactor wrapper into `Builder` inside the tree if it causes massive re-renders |
| `context.read` cached at top of build | Move inline directly into action callbacks (`onPressed`) |
