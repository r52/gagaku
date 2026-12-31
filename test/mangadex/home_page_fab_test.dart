import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/mangadex/lists.dart';
import 'package:gagaku/mangadex/main.dart';
import 'package:gagaku/mangadex/model/model.dart';
import 'package:gagaku/mangadex/model/types.dart';
import 'package:gagaku/model/config.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/update_checker.dart';
import 'package:gagaku/util/default_scroll_controller.dart';
import 'package:gagaku/util/ui.dart';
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

class _User extends LoggedUser {
  _User(this.user);

  final User? user;

  @override
  Future<User?> build() async => user;
}

const _user = User(
  id: 'user',
  attributes: UserAttributes(username: 'user'),
);

/// Swaps its scroll view like the feed's chapter/manga toggle.
class _Page extends StatefulWidget {
  const _Page();

  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  int _view = 0;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      TextButton(
        onPressed: () => setState(() => _view++),
        child: const Text('swap'),
      ),
      Expanded(
        child: CustomScrollView(
          key: ValueKey(_view),
          controller: DefaultScrollController.of(context),
          slivers: const [SliverToBoxAdapter(child: SizedBox(height: 5000))],
        ),
      ),
    ],
  );
}

Future<GoRouter> _pumpHome(
  WidgetTester tester,
  String location, {
  User? user = _user,
  Widget page = const _Page(),
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(400, 800);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      ShellRoute(
        builder: (_, _, child) => MangaDexHomePage(child: child),
        routes: [
          for (final path in [
            '/',
            GagakuRoute.chapterfeed,
            GagakuRoute.library,
            GagakuRoute.lists,
            GagakuRoute.history,
          ])
            GoRoute(
              path: path,
              pageBuilder: (_, state) => CustomTransitionPage<void>(
                key: state.pageKey,
                transitionsBuilder: Styles.fadeThroughTransitionBuilder,
                child: page,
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
      loggedUserProvider.overrideWith(() => _User(user)),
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
  return router;
}

bool _fabVisible(WidgetTester tester) =>
    tester
        .widget<AnimatedScale>(
          find.descendant(
            of: find.byType(ScrollToTopFab),
            matching: find.byType(AnimatedScale),
          ),
        )
        .scale ==
    1;

ScrollPosition _position(WidgetTester tester) => tester
    .state<ScrollableState>(
      find.descendant(
        of: find.byType(CustomScrollView),
        matching: find.byType(Scrollable),
      ),
    )
    .position;

void main() {
  for (final path in ['/', GagakuRoute.chapterfeed, GagakuRoute.history]) {
    testWidgets('scroll-to-top button works on $path', (tester) async {
      await _pumpHome(tester, path);
      expect(find.byType(Scaffold), findsOneWidget);
      expect(_fabVisible(tester), isFalse);

      _position(tester).jumpTo(800);
      await tester.pumpAndSettle();
      expect(_fabVisible(tester), isTrue);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(_position(tester).pixels, 0);
      expect(_fabVisible(tester), isFalse);
    });
  }

  testWidgets('scroll-to-top button hides when the page swaps its view', (
    tester,
  ) async {
    await _pumpHome(tester, GagakuRoute.chapterfeed);
    _position(tester).jumpTo(800);
    await tester.pumpAndSettle();
    expect(_fabVisible(tester), isTrue);

    await tester.tap(find.text('swap'));
    await tester.pumpAndSettle();
    expect(_position(tester).pixels, 0);
    expect(_fabVisible(tester), isFalse);
  });

  testWidgets('scroll-to-top button ignores the outgoing tab', (tester) async {
    final router = await _pumpHome(tester, GagakuRoute.history);
    // The outgoing page is still scrolling as the tab changes.
    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, -300),
      3000,
    );
    await tester.pump(const Duration(milliseconds: 50));

    router.go(GagakuRoute.chapterfeed);
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      expect(_fabVisible(tester), isFalse, reason: 'frame $i');
    }
    await tester.pumpAndSettle();
    expect(_position(tester).pixels, 0);
    expect(_fabVisible(tester), isFalse);
  });

  testWidgets('tapping the current tab without a scroll view does nothing', (
    tester,
  ) async {
    await _pumpHome(tester, GagakuRoute.library, page: const SizedBox());
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(Icons.collections),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('snackbars do not cover the button', (tester) async {
    await _pumpHome(tester, GagakuRoute.lists);
    final button = find.byType(FloatingActionButton);
    ScaffoldMessenger.of(tester.element(button))
        .showSnackBar(const SnackBar(content: Text('message')));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(button).overlaps(tester.getRect(find.byType(SnackBar))),
      isFalse,
    );
  });

  testWidgets('new list button needs a login', (tester) async {
    await _pumpHome(tester, GagakuRoute.lists, user: null);
    expect(find.byType(MangaDexNewListFab), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('new list button shows only on the lists tab', (tester) async {
    final router = await _pumpHome(tester, GagakuRoute.lists);
    expect(find.text(t.mangadex.newList), findsOneWidget);

    router.go(GagakuRoute.library);
    await tester.pumpAndSettle();
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('each destination opens and selects its own tab', (tester) async {
    final router = await _pumpHome(tester, GagakuRoute.history);
    for (final (index, (icon, path)) in [
      (Icons.home, '/'),
      (Icons.menu_book, GagakuRoute.chapterfeed),
      (Icons.collections, GagakuRoute.library),
      (Icons.list, GagakuRoute.lists),
      (Icons.history, GagakuRoute.history),
    ].indexed) {
      final bar = find.byType(NavigationBar);
      await tester.tap(find.descendant(of: bar, matching: find.byIcon(icon)));
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, path);
      expect(tester.widget<NavigationBar>(bar).selectedIndex, index);
    }
  });
}
