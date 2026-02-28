---
name: Clean Code Audit (Master Reviewer)
description: Systematic scan of a feature for architectural compliance — acts as an orchestrater invoking all project Rules.
references:
  - .agents/rules/clean_architecture_enforcement.md
  - .agents/rules/dependency_injection_purity.md
  - .agents/rules/cubit_and_state_management.md
  - .agents/rules/page_widget_layouting.md
  - .agents/rules/atomic_design_and_assets.md
  - .agents/rules/localization_enforcement.md
  - .agents/rules/routing_enforcement.md
last_verified: 2026-02-23
---

# Skill: Clean Code Audit (Master Reviewer)

This skill acts as an automated Code Reviewer. It orchestrates the examination of existing code and forces compliance against the 7 core architectural constraints of the project.

Rather than re-teaching the "Why" and "How" of every single rule, this skill relies on the AI agent reading all 7 attached `references` (Rules) into memory, and then scanning the target codebase against them.

## Context
Use this skill when:
- The USER asks "Audit", "Review", "Clean up", or "Fix architecture" in a file or feature.

---

## The Audit Core Rules Engine

When auditing a feature, you **MUST** read the target files (Cubit, State, Page, and Section widgets) and actively verify them against the following core Rules:

1. **Rule 2 (Clean Architecture)**: Ensure strictly separated Presentation, Domain, and Data layers. No direct repository access from the UI.
2. **Rule 9 (Dependency Injection)**: Ensure no direct instantiations (`final obj = new Obj()`). Verify the feature's `locator.dart` is clean.
3. **Rule 12 (Cubit & State Management)**: Ensure strict method execution ordering, pure `Equatable` data classes, and BLoC isolation.
4. **Rule 11 (Page Layouting)**: Ensure the Page is strictly a composer, and heavy logic/widgets are extracted into `_section` files.
5. **Rule 3 (Atomic Design & Assets)**: Ensure everything uses Atomic widget prefixes, `context.color`, and generated constants. **NO hardcoded hex colors or widget compositions.**
6. **Rule 8 (Localization)**: Ensure absolutely **NO hardcoded strings** exist in the UI presentation layer (`Text()`, `hintText:`, etc.).
7. **Rule 6 (Routing Enforcement)**: Ensure `context.pushNamed/goNamed` is used strictly via `ConstantRoutes`.

---

## Execution Flow

To perform a professional, comprehensive Clean Code Audit, execute these steps in order:

1. **Read** the target feature's Cubit, State, Page, and Section files into memory.
2. **Scan** each file line-by-line against the 7 Rules listed above.
3. **Report** all violations found to the user, strictly citing the Rule number being broken.
4. **Fix** violations sequentially in priority order: Architecture → State → UI → Theming → Localization → Routing. Use the *Related Skills* below to execute complex refactors.
5. **Verify** with `flutter analyze` after changes are applied.

---

## Related Action Skills

If you detect violations during your Scan, rely on these specialized "How-To" skills to actually execute the fixes cleanly:

| Violation Type Found | Execute Skill to Fix |
|---|---|
| Hardcoded strings | `localization_manager.md` |
| Hardcoded colors | `theme_palette_generator.md` |
| Monolithic massive Page widget | `ui_component_extraction.md` |
| Form and GlobalKey issues | `build_complex_form.md` |
| Disconnected BLoC or loading state issues | `bloc_to_ui_wiring.md` |
| `Navigator.push` usage | `route_wiring.md` |
