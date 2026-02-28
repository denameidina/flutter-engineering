---
name: Responsive Layout
description: Adapts page layouts across mobile, tablet, and desktop breakpoints using morpheme_responsive and the project's Atomic Design system.
references:
  - .agents/rules/page_widget_layouting.md
last_verified: 2026-02-23
---

# Skill: Responsive Layout

This skill guides you through building responsive layouts that adapt across mobile, tablet, and desktop screen sizes using the `morpheme_responsive` package and following **Rule 11 (Page & Widget Layouting)**.

## Context
Use this skill when:
- The USER asks "Make this page responsive", "Support tablet layout", or "Adapt the UI for larger screens."
- A page needs to display differently across mobile and tablet (e.g., single column → two columns).

## Key Package: morpheme_responsive

The project uses `morpheme_responsive` (already in `pubspec.yaml`) which provides:
- `MorphemeResponsive.builder` — wraps `MaterialApp` to enable responsive design
- `MorphemeBreakpoint` — defines breakpoint ranges with design dimensions
- `MorphemeResponsiveTarget` — enum: `mobile`, `tablet`, `desktop`

## Step 1: Setup MorphemeResponsive.builder

Wrap the `MaterialApp` in `app.dart` with `MorphemeResponsive.builder`:

```dart
import 'package:morpheme_responsive/morpheme_responsive.dart';

return MaterialApp.router(
  builder: (context, child) => MorphemeResponsive.builder(
    breakpoints: const [
      MorphemeBreakpoint.mobile(),   // 0 – 599
      MorphemeBreakpoint.tablet(),   // 600 – 1199
      MorphemeBreakpoint.desktop(),  // 1200+
    ],
    child: child,
  ),
  // ...existing config
);
```

### Custom Breakpoints
Override the default breakpoints with custom `widthDesign` and `heightDesign` (set to portrait):

```dart
MorphemeResponsive.builder(
  breakpoints: const [
    MorphemeBreakpoint(
      start: 0, end: 599,
      widthDesign: 360, heightDesign: 800,
      target: MorphemeResponsiveTarget.mobile,
    ),
    MorphemeBreakpoint(
      start: 600, end: 1199,
      widthDesign: 834, heightDesign: 1194,
      target: MorphemeResponsiveTarget.tablet,
    ),
    MorphemeBreakpoint(
      start: 1200, end: double.infinity,
      widthDesign: 1024, heightDesign: 1440,
      target: MorphemeResponsiveTarget.desktop,
    ),
  ],
  child: child,
)
```

### Default Breakpoint Ranges

| Target | Start | End | Default widthDesign | Default heightDesign |
|---|---|---|---|---|
| `mobile` | 0 | 599 | 360 | 800 |
| `tablet` | 600 | 1199 | 834 | 1194 |
| `desktop` | 1200 | ∞ | 1024 | 1440 |

## Step 2: Detect Current Breakpoint

After setup, use `MorphemeResponsive.of(context)` to get the current breakpoint and target:

```dart
final responsive = MorphemeResponsive.of(context);
final target = responsive.target;

if (target == MorphemeResponsiveTarget.mobile) {
  // Mobile layout
} else if (target == MorphemeResponsiveTarget.tablet) {
  // Tablet layout
} else {
  // Desktop layout
}
```

## Step 3: Responsive Section Widgets

Per **Rule 11**, apply responsive logic inside individual Sections (`widgets/*_section.dart`), not at the Page level:

```dart
// widgets/product_list_section.dart
class ProductListSection extends StatelessWidget {
  const ProductListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final target = MorphemeResponsive.of(context).target;

    switch (target) {
      case MorphemeResponsiveTarget.mobile:
        return _buildListLayout(context);
      case MorphemeResponsiveTarget.tablet:
      case MorphemeResponsiveTarget.desktop:
        return _buildGridLayout(context, target);
    }
  }

  Widget _buildListLayout(BuildContext context) {
    return ListViewPagination<ProductEntity>(...);
  }

  Widget _buildGridLayout(BuildContext context, MorphemeResponsiveTarget target) {
    final columns = target == MorphemeResponsiveTarget.desktop ? 4 : 3;
    return GridViewPagination<ProductEntity>(
      crossAxisCount: columns,
      ...
    );
  }
}
```

## Step 4: Responsive Page Structure

The Page remains the orchestrator (Rule 11 §1). Use `MorphemeResponsive.of(context)` when the page structure itself changes:

```dart
// pages/product_page.dart
@override
Widget build(BuildContext context) {
  final target = MorphemeResponsive.of(context).target;

  return Scaffold(
    appBar: AppBar(title: const Text('Products')),
    body: target == MorphemeResponsiveTarget.mobile
        ? SingleChildScrollView(
            padding: EdgeInsets.all(ConstantSizes.defaultPadding),
            child: Column(
              children: [
                SearchSection(),
                AtomSpacing.vertical16(),
                ProductListSection(),
              ],
            ),
          )
        : Row(
            children: [
              Expanded(flex: 1, child: FilterSection()),
              Expanded(flex: 2, child: ProductListSection()),
            ],
          ),
  );
}
```

## Step 5: Responsive Spacing

Use `ConstantSizes` constants (Rule 11 §4) scaled by target:

```dart
double sectionGap(MorphemeResponsiveTarget target) {
  switch (target) {
    case MorphemeResponsiveTarget.desktop:
      return ConstantSizes.s32;
    case MorphemeResponsiveTarget.tablet:
      return ConstantSizes.s24;
    case MorphemeResponsiveTarget.mobile:
      return ConstantSizes.s16;
  }
}

EdgeInsets sectionPadding(MorphemeResponsiveTarget target) {
  switch (target) {
    case MorphemeResponsiveTarget.desktop:
      return const EdgeInsets.symmetric(
        horizontal: ConstantSizes.s64,
        vertical: ConstantSizes.s24,
      );
    case MorphemeResponsiveTarget.tablet:
      return const EdgeInsets.symmetric(
        horizontal: ConstantSizes.s32,
        vertical: ConstantSizes.s16,
      );
    case MorphemeResponsiveTarget.mobile:
      return const EdgeInsets.all(ConstantSizes.defaultPadding);
  }
}
```

## Common Responsive Patterns

### Adaptive Column Count
```dart
int gridColumns(MorphemeResponsiveTarget target) {
  switch (target) {
    case MorphemeResponsiveTarget.desktop: return 4;
    case MorphemeResponsiveTarget.tablet: return 3;
    case MorphemeResponsiveTarget.mobile: return 2;
  }
}
```

### Constrained Width (Max Width Container)
For very wide screens, prevent content from stretching:

```dart
Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 800),
    child: YourContent(),
  ),
)
```

### Orientation-Aware Layout
When you need portrait vs landscape differentiation:

```dart
OrientationBuilder(
  builder: (context, orientation) {
    if (orientation == Orientation.landscape) {
      return Row(children: [ImageSection(), FormSection()]);
    }
    return Column(children: [ImageSection(), FormSection()]);
  },
)
```

## Decision Guide

| Scenario | Approach |
|---|---|
| Section adapts internally (e.g., list → grid) | `MorphemeResponsive.of(context).target` inside the Section |
| Page structure changes (e.g., stack → side-by-side) | `MorphemeResponsive.of(context).target` at the Page `Scaffold.body` level |
| Need orientation only | `OrientationBuilder` |
| Prevent overly wide content | `ConstrainedBox` with `maxWidth` |
