---
name: Scaffold New Feature (Master Orchestrator)
description: The Master Checklist for end-to-end feature creation — links to CLI workflows, API wiring, route registration, and UI building.
workflows:
  - /morpheme_lite_feature
  - /morpheme_lite_json2dart
references:
  - .agents/skills/route_wiring.md
  - .agents/skills/bloc_to_ui_wiring.md
  - .agents/skills/build_complex_form.md
  - .agents/skills/ui_component_extraction.md
  - .agents/rules/clean_architecture_enforcement.md
last_verified: 2026-02-23
---

# Skill: Scaffold New Feature (Master Orchestrator)

This skill acts as the **Master Checklist** for building a completely new feature module from scratch. Instead of re-teaching the micro-steps, it orchestrates the existing specialized workflows and skills in the correct order to guarantee a flawless integration.

## Context
Use this skill when:
- The USER asks "Create a new Settings page", "Add a Profile feature", or "Build a new screen."
- A completely new feature module is needed from top to bottom.

---

## The Master Checklist

Follow these steps strictly in order.

### Step 1: Generate the Feature & Page
Trigger the dedicated CLI workflow to rapidly scaffold the layers and files.
👉 **Action**: Run the `/morpheme_lite_feature` Workflow.

### Step 2: Register Locator Globally (CRITICAL)
Once the workflow finishes, the CLI has created a `locator.dart` file inside the new feature folder, but it is **not** automatically registered in the app's master locator.

1. Open `lib/core/global_variable.dart`
2. Import the new feature's locator and call its setup function inside `setupLocator()`:

```dart
// lib/core/global_variable.dart
import 'package:morpheme_flutter_lite/features/your_new_feature/locator.dart';

void setupLocator() {
  // ... existing locators
  setupLocatorYourNewFeature();  // Add this!
}
```

### Step 3: Wire Up Routing
The generated page is inaccessible until it's added to the GoRouter ecosystem.
👉 **Action**: Follow the `route_wiring.md` Skill to add the constant, the feature route file, and register it in the master router.

### Step 4: Generate the API Layer (If Needed)
If this feature needs to talk to a backend, you must generate the Data/Domain schemas before writing any UI code.
👉 **Action**: Run the `/morpheme_lite_json2dart` Workflow to update the YAML and compile the BLoCs.

### Step 5: Wire the Cubit to the Generated API
Once `json2dart` generates the API BLoCs, the Presentation layer's Cubit must be hooked up to listen to them.
👉 **Action**: Follow the `bloc_to_ui_wiring.md` Skill to inject the BLoCs, set up providers/listeners, and build the Skeletonizer loading states.

### Step 6: Build the UI Sections
With the state pumping data flawlessly, slice the raw Page file into Morpheme Atomic sections.
👉 **Action**: Follow the `ui_component_extraction.md` Skill (and optionally `build_complex_form.md`) to build out the final visuals cleanly.

---

## Related Skills Matrix

Use this matrix to jump into the specific deep-dive for whatever step you are currently stuck on:

| Goal | Documentation to Read |
|---|---|
| Run CLI to create folders | `/morpheme_lite_feature` (Workflow) |
| Run CLI to create API BLoCs | `/morpheme_lite_json2dart` (Workflow) |
| Connect page to GoRouter | `route_wiring.md` (Skill) |
| Connect BLoC to Cubit UI | `bloc_to_ui_wiring.md` (Skill) |
| Refactor monolithic UI file | `ui_component_extraction.md` (Skill) |
| Build TextFields and Buttons | `build_complex_form.md` (Skill) |
