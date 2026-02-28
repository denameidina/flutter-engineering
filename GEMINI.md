# Mobile Nafanesia Work

## Project Overview
Mobile application for **Nafanesia Academy**, built with **Flutter** and the **Morpheme Lite** framework. It strictly follows a feature-driven **Clean Architecture** to ensure scalability and maintainability.

### Core Technologies
- **Framework**: Flutter (`morpheme_flutter_lite`)
- **State Management**: Bloc/Cubit (implied by Morpheme framework and `bloc_test`)
- **Navigation**: `go_router`
- **Dependency Injection**: `get_it`
- **Networking**: `morpheme_http`
- **UI Components**: `skeletonizer`, `morpheme_responsive`, `google_fonts`, `flutter_svg`, `flutter_map`

## 🤖 AI Agent Guidelines & Pointers (CRITICAL)
This project contains an extensive set of specialized rules, skills, and workflows located in the `.agents/` directory. 
**When assisting with tasks in this project, you MUST refer to these files BEFORE making any changes.**

### Rules (`.agents/rules/`)
Always read and enforce these rules when making architectural or structural changes:
- **Clean Architecture:** `clean_architecture_enforcement.md`
- **State Management:** `cubit_and_state_management.md`
- **Dependency Injection:** `dependency_injection_purity.md`
- **Error Handling:** `error_handling_and_either.md`
- **UI & Layout:** `page_widget_layouting.md`, `atomic_design_and_assets.md`, `loading_and_skeletonizer.md`
- **Routing:** `routing_enforcement.md`

### Workflows (`.agents/workflows/`)
Always follow these step-by-step guides when scaffolding or code-generating:
- **Feature Generation:** `morpheme_lite_feature.md`
- **Page Generation:** `morpheme_lite_page.md`
- **Endpoints & JSON:** `morpheme_lite_endpoint.md`, `morpheme_lite_json2dart.md`
- **Assets & Config:** `morpheme_lite_assets.md`, `morpheme_lite_config.md`, `morpheme_lite_color2dart.md`, `morpheme_lite_l10n.md`

### Skills (`.agents/skills/`)
Consult these files for complex implementation details:
- **Master Skill Index:** `master_skill_index.md`
- **Common Tasks:** `api_integration_debugger.md`, `bloc_to_ui_wiring.md`, `navigation_flow.md`
- **Complex UI:** `build_complex_form.md`, `pagination_list.md`, `pull_to_refresh.md`, `search_filter.md`

## 🛠️ Building and Running

You MUST use the **Morpheme CLI Lite** (`morpheme_lite`) to run, build, and manage this project. Do not use standard `flutter run` unless explicitly required.

### Environments (Flavors)
- **Development (Dev):** `morpheme_lite run -f dev`
- **Staging (Stag):** `morpheme_lite run -f stag`
- **Production (Prod):** `morpheme_lite run -f prod`

### Building Binaries
- **Android APK:** `morpheme_lite build apk -f prod`
- **Android AppBundle:** `morpheme_lite build appbundle -f prod`
- **iOS IPA:** `morpheme_lite build ipa -f prod`

### Code Generation Tools
Run these commands whenever underlying data changes:
- `morpheme_lite json2dart` (API models)
- `morpheme_lite assets` (Safe asset generation)
- `morpheme_lite l10n` (Localization)
- `morpheme_lite color2dart` (Color constants)

## 📂 Project Structure
- `lib/core/`: Shared logic, extensions, constants, global state, and themes.
- `lib/features/`: Feature-specific modules (e.g., `auth`, `home`, `attendance`).
- `lib/routes/`: GoRouter navigation logic.
- `lib/locator.dart` & `lib/core/locator.dart`: GetIt Dependency Injection setup.