import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atom_badge.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atom_text.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_themes/src/morpheme_theme_light.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final theme = MorphemeThemeLight();
  final themeData = theme.themeData;
  final morphemeColor = theme.color;

  Widget buildTestableWidget(Widget widget) {
    return MaterialApp(
      theme: themeData,
      home: Scaffold(body: Center(child: widget)),
    );
  }

  group('AtomBadge Widget Test', () {
    testWidgets('should render primary badge correctly', (tester) async {
      const text = 'Primary';
      await tester.pumpWidget(
        buildTestableWidget(const AtomBadge.primary(text: text)),
      );

      expect(find.text(text), findsOneWidget);

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, morphemeColor.primary.withValues(alpha: .2));

      final atomText = tester.widget<AtomText>(find.byType(AtomText));
      expect(atomText.color, morphemeColor.primary);
    });

    testWidgets('should render info badge correctly', (tester) async {
      const text = 'Info';
      await tester.pumpWidget(
        buildTestableWidget(const AtomBadge.info(text: text)),
      );

      expect(find.text(text), findsOneWidget);

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, morphemeColor.bgInfo);

      final atomText = tester.widget<AtomText>(find.byType(AtomText));
      expect(atomText.color, morphemeColor.info);
    });

    testWidgets('should render success badge correctly', (tester) async {
      const text = 'Success';
      await tester.pumpWidget(
        buildTestableWidget(const AtomBadge.success(text: text)),
      );

      expect(find.text(text), findsOneWidget);

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, morphemeColor.bgSuccess);

      final atomText = tester.widget<AtomText>(find.byType(AtomText));
      expect(atomText.color, morphemeColor.success);
    });

    testWidgets('should render warning badge correctly', (tester) async {
      const text = 'Warning';
      await tester.pumpWidget(
        buildTestableWidget(const AtomBadge.warning(text: text)),
      );

      expect(find.text(text), findsOneWidget);

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, morphemeColor.bgWarning);

      final atomText = tester.widget<AtomText>(find.byType(AtomText));
      expect(atomText.color, morphemeColor.warning);
    });

    testWidgets('should render error badge correctly', (tester) async {
      const text = 'Error';
      await tester.pumpWidget(
        buildTestableWidget(const AtomBadge.error(text: text)),
      );

      expect(find.text(text), findsOneWidget);

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, morphemeColor.bgError);

      final atomText = tester.widget<AtomText>(find.byType(AtomText));
      expect(atomText.color, morphemeColor.error);
    });

    testWidgets('should render grey badge correctly', (tester) async {
      const text = 'Grey';
      await tester.pumpWidget(
        buildTestableWidget(const AtomBadge.grey(text: text)),
      );

      expect(find.text(text), findsOneWidget);

      final container = tester.widget<Container>(find.byType(Container));
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, morphemeColor.bgGrey);

      final atomText = tester.widget<AtomText>(find.byType(AtomText));
      expect(atomText.color, morphemeColor.grey);
    });
  });
}
