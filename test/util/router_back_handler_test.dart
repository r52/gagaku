import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/util/router_back_handler.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late GoRouter router;
  late List<bool> reports;

  Future<void> pumpApp(WidgetTester tester) async {
    reports = [];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
          reports.add(call.arguments as bool);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    router = GoRouter(
      routes: [
        ShellRoute(
          builder: (context, state, child) => Scaffold(body: child),
          routes: [
            GoRoute(path: '/', builder: (context, state) => const Text('home')),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        builder: (context, child) => RouterBackHandler(
          routerDelegate: router.routerDelegate,
          child: child!,
        ),
      ),
    );
    // Back ownership is only reported once the app has a lifecycle state.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  }

  Future<void> openAndCloseRootDialog(WidgetTester tester, String page) async {
    showDialog<void>(
      context: tester.element(find.text(page)),
      builder: (context) => const AlertDialog(title: Text('dialog')),
    );
    await tester.pumpAndSettle();
    expect(reports.last, isTrue);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('dialog'), findsNothing);
  }

  testWidgets('keeps Back for a nested page after a root dialog closes', (
    tester,
  ) async {
    await pumpApp(tester);
    // Pushed straight onto the shell's navigator, not through GoRouter.
    Navigator.of(tester.element(find.text('home'))).push(
      MaterialPageRoute<void>(builder: (context) => const Text('settings')),
    );
    await tester.pumpAndSettle();
    expect(reports.last, isTrue);

    await openAndCloseRootDialog(tester, 'settings');
    expect(reports.last, isTrue);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(reports.last, isFalse);
  });

  testWidgets('releases Back to the system when nothing can pop', (
    tester,
  ) async {
    await pumpApp(tester);

    await openAndCloseRootDialog(tester, 'home');
    expect(reports.last, isFalse);
  });
}
