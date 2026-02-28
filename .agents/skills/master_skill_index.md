---
name: Master Skill Index
description: The ultimate reading order and dependency graph for Morpheme Flutter Lite skills.
last_verified: 2026-02-23
---

# Master Skill Index & Reading Order

Welcome to the Morpheme Flutter Lite skill library! 

This index organizes the 21 project skills into a strict, logical **Reading Order** (Levels 0 through 4). This guarantees that foundational concepts (like scaffolding and UI atoms) are mastered before advanced UX recipes (like reactive filters or pagination) are attempted.

If you are an AI Agent or a Developer new to the project, **read the skills in this exact order**.

## Context
Use this index when:
- The USER asks "What order should I build things?", "What skills are available?", or "How do I learn the architecture?"
- You as an AI Agent need to understand the boundaries and reading order of the project's documentation.
- You are onboarding developers to the project and need to point them to a structured learning path.

---

## Level 0: The Core Orchestrators (Start Here)
You must understand how to generate, verify, and safely teardown features before writing a single line of code.

1. [Scaffold New Feature](scaffold_new_feature.md) — The master checklist and orchestrator for creating a new feature's boilerplate.
2. [Feature Safety Teardown](feature_safety_teardown.md) — How to safely and completely remove a feature.
3. [Clean Code Audit](clean_code_audit.md) — The ultimate code review process for any completed feature.
4. [API Integration Debugger](api_integration_debugger.md) — The ultimate troubleshooting guide for when things break.

---

## Level 1: The UI Foundation (Pages & Components)
Once a feature is scaffolded, how do you map raw Flutter widgets to the Morpheme atomic design system?

5. [UI Component Extraction](ui_component_extraction.md) — Breaking a monolithic Page into Sections and reusable Atoms.
6. [Responsive Layout](responsive_layout.md) — Adapting that Page for tablet and desktop breakpoints.
7. [Theme Palette Generator](theme_palette_generator.md) — Applying standardized styling using `context.color`.
8. [Localization Manager](localization_manager.md) — Applying internationalization using `context.s`.

---

## Level 2: Navigation & Routing
How do the independent Pages connect to each other?

9. [Route Wiring](route_wiring.md) — Defining GoRouter paths and route constants.
10. [Navigation Flow](navigation_flow.md) — Executing `context.pushNamed` safely.

---

## Level 3: State Management & BLoC
How do we wire business logic to the UI Sections?

11. [BLoC to UI Wiring](bloc_to_ui_wiring.md) — The core wiring from BLoC → Cubit → UI using `state.when` and Providers.
12. [Frontend Mock Repository](frontend_mock_repository.md) — How to mock the API locally when developing the UI.
13. [Error Boundary](error_boundary.md) — Standardized failure handling via automated Snackbars and Retry logic.
14. [Global State Management](global_state_management.md) — How to define, inject, read, and mutate app-global state.
15. [Network Edge Cases & Recovery](error_recovery_edge_cases.md) — Configuring `morpheme_http` inside locator.dart to natively handle JWT injection, Timeouts, and 401s.

---

## Level 4: Advanced UX Patterns (The Playbooks)
Specific, complex UI pattern cookbooks built strictly on top of the Level 3 state management patterns.

16. [Build Complex Form](build_complex_form.md) — Reactive forms, MoleculeTextFields, and validation logic.
17. [Image Upload Flow](image_upload_flow.md) — Image Pickers and multipart API uploads.
18. [Pagination List](pagination_list.md) — Infinite scroll lists and skeletons using `PagingController`.
19. [Search Filter](search_filter.md) — Adding debounced `AtomSearch` to a paginated list.
20. [Pull to Refresh](pull_to_refresh.md) — Adding swipe-to-refresh to non-paginated views using `AtomRefreshIndicator`.
21. [Bottom Sheet Dialog](bottom_sheet_dialog.md) — Native context alerts, confirmations, and bottom sheets.
