import 'package:material_ui/material_ui.dart';
import 'package:gagaku/app_navigation.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/mangadex/lists.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/util/default_scroll_controller.dart';
import 'package:gagaku/model/startup_section.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// The home shell's tabs, in navigation bar order.
enum _HomeTab {
  front('/'),
  feed(GagakuRoute.chapterfeed),
  library(GagakuRoute.library),
  lists(GagakuRoute.lists),
  history(GagakuRoute.history);

  const _HomeTab(this.path);

  final String path;

  static _HomeTab of(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    return values.firstWhere((tab) => tab.path == path, orElse: () => front);
  }

  void go(BuildContext context) => switch (this) {
    front => const MangaDexFrontRoute().go(context),
    feed => const MangaDexChapterFeedRoute().go(context),
    library => const MangaDexLibraryRoute().go(context),
    lists => const MangaDexListsRoute().go(context),
    history => const MangaDexHistoryFeedRoute().go(context),
  };

  NavigationRailDestination destination(Translations t) {
    final (icon, label) = switch (this) {
      front => (Icons.home, t.mangadex.home),
      feed => (Icons.menu_book, t.mangadex.myFeed),
      library => (Icons.collections, t.library),
      lists => (Icons.list, t.mangadex.myLists),
      history => (Icons.history, t.history.text),
    };
    return NavigationRailDestination(icon: Icon(icon), label: Text(label));
  }
}

class MangaDexHomePage extends HookConsumerWidget {
  const MangaDexHomePage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTab = _HomeTab.of(context);
    final t = context.t;
    final scroll = useHomeTabScroll(selectedTab);

    void onDestination(int index) {
      final tab = _HomeTab.values[index];
      if (tab != selectedTab) {
        tab.go(context);
        return;
      }
      scroll.scrollToTop();
    }

    return AppNavigationScaffold(
      section: StartupSection.mangaDex,
      restorationId: 'md_home_restore',
      destinations: [for (final tab in _HomeTab.values) tab.destination(t)],
      selectedIndex: selectedTab.index,
      onDestinationSelected: onDestination,
      floatingActionButton: switch (selectedTab) {
        _HomeTab.front ||
        _HomeTab.feed ||
        _HomeTab.history => HomeScrollToTopFab(scroll: scroll),
        _HomeTab.lists => const MangaDexNewListFab(),
        _HomeTab.library => null,
      },
      child: DefaultScrollController(
        controller: scroll.controller,
        child: child,
      ),
    );
  }
}
