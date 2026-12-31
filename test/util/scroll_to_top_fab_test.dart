import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/util/ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('a rounding error does not count as scrolled', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              controller: controller,
              child: const SizedBox(height: 5000),
            ),
            floatingActionButton: ScrollToTopFab(controller: controller),
          ),
        ),
      ),
    );
    double scale() =>
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;

    // Seen on a page whose content exactly fills the viewport.
    controller.jumpTo(1.1368683772161603e-13);
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
    expect(scale(), 0);

    controller.jumpTo(1);
    await tester.pumpAndSettle();
    expect(scale(), 1);
  });
}
