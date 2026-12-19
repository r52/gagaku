import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/util/ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<OutlinedBorder> pressedShape(
    WidgetTester tester,
    Widget button,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData().withExpressiveButtons(),
        home: Scaffold(body: Center(child: button)),
      ),
    );
    final gesture = await tester.startGesture(
      tester.getCenter(find.byWidget(button)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 200));
    final material = tester.widget<Material>(
      find.descendant(
        of: find.byWidget(button),
        matching: find.byType(Material),
      ),
    );
    await gesture.up();
    await tester.pumpAndSettle();
    return material.shape! as OutlinedBorder;
  }

  const pressed = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(8.0)),
  );
  const label = Text('Button');

  for (final (name, button) in [
    ('text', TextButton(onPressed: () {}, child: label)),
    ('elevated', ElevatedButton(onPressed: () {}, child: label)),
    ('filled', FilledButton(onPressed: () {}, child: label)),
    ('tonal', FilledButton.tonal(onPressed: () {}, child: label)),
    ('icon', IconButton(onPressed: () {}, icon: const Icon(Icons.add))),
    (
      'Styles.buttonStyle',
      ElevatedButton(
        style: Styles.buttonStyle(),
        onPressed: () {},
        child: label,
      ),
    ),
    (
      'Styles.squareIconButtonStyle',
      IconButton(
        style: Styles.squareIconButtonStyle(),
        onPressed: () {},
        icon: const Icon(Icons.add),
      ),
    ),
    ('ButtonChip', ButtonChip(text: 'Tag', onPressed: () {})),
  ]) {
    testWidgets('$name buttons tighten their corners while pressed', (
      tester,
    ) async {
      expect(await pressedShape(tester, button), pressed);
    });
  }
}
