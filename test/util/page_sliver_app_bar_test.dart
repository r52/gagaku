import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/util/ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pumpPage(
    WidgetTester tester, {
    Widget? leading = const BackButton(),
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              PageSliverAppBar(title: 'Page title', leading: leading),
              SliverList.builder(
                itemCount: 60,
                itemBuilder: (context, index) =>
                    ListTile(title: Text('Item $index')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('shows a back button by default and none when null', (
    tester,
  ) async {
    await pumpPage(tester);
    expect(find.byType(BackButton), findsOneWidget);

    await pumpPage(tester, leading: null);
    expect(find.byType(BackButton), findsNothing);
  });
}
