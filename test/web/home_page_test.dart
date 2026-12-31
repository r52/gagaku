import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/model/config.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/update_checker.dart';
import 'package:gagaku/util/default_scroll_controller.dart';
import 'package:gagaku/util/ui.dart';
import 'package:gagaku/web/main.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class _Settings extends GagakuSettings {
  @override
  GagakuConfig build() => GagakuConfig(checkForUpdates: false);
}

class _Updates extends UpdateChecker {
  @override
  Future<UpdateResult> build() async => const UpdateResultUpToDate();
}

void main() {
  testWidgets('destinations open their tab, or scroll the current one to top', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);

    // Icons as shown while the tab is not selected.
    const tabs = [
      (Icons.home_outlined, GagakuRoute.extension),
      (Icons.menu_book, GagakuRoute.extensionUpdates),
      (Icons.favorite_border, GagakuRoute.extensionSaved),
      (Icons.history, GagakuRoute.extensionHistory),
    ];
    final router = GoRouter(
      initialLocation: GagakuRoute.extensionHistory,
      routes: [
        ShellRoute(
          builder: (_, _, child) => WebSourceHomePage(child: child),
          routes: [
            for (final (_, path) in tabs)
              GoRoute(
                path: path,
                builder: (context, _) => ListView(
                  controller: DefaultScrollController.of(context),
                  children: const [SizedBox(height: 5000)],
                ),
              ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    final container = ProviderContainer.test(
      overrides: [
        gagakuSettingsProvider.overrideWith(_Settings.new),
        updateCheckerProvider.overrideWith(_Updates.new),
      ],
    );
    await tester.pumpWidget(
      TranslationProvider(
        child: UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(routerConfig: router),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bar = find.byType(NavigationBar);
    for (final (index, (icon, path)) in tabs.indexed) {
      await tester.tap(
        find.descendant(of: bar, matching: find.byIcon(icon)).first,
      );
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, path);
      expect(tester.widget<NavigationBar>(bar).selectedIndex, index);
    }

    final position = tester
        .state<ScrollableState>(
          find.descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          ),
        )
        .position;
    expect(find.byType(ScrollToTopFab), findsOneWidget);
    position.jumpTo(800);
    await tester.tap(
      find.descendant(of: bar, matching: find.byIcon(Icons.history)).first,
    );
    await tester.pumpAndSettle();
    expect(position.pixels, 0);

    position.jumpTo(800);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(position.pixels, 0);

    router.go(GagakuRoute.extensionSaved);
    await tester.pumpAndSettle();
    expect(find.byType(ScrollToTopFab), findsNothing);
  });
}
