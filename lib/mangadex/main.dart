import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gagaku/app_navigation.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/mangadex/lists.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/util/default_scroll_controller.dart';
import 'package:gagaku/util/ui.dart';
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
    final controllers = useRef<Map<_HomeTab, ScrollController>>({});
    final attachments = useValueNotifier(0);

    // Scroll views attach and detach while the tree is being built, and
    // controllers don't notify about it.
    void onAttachmentChanged(ScrollPosition _) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) attachments.value++;
      });
    }

    final activeController = controllers.value.putIfAbsent(
      selectedTab,
      () => ScrollController(
        onAttach: onAttachmentChanged,
        onDetach: onAttachmentChanged,
      ),
    );

    useEffect(() {
      return () {
        for (final c in controllers.value.values) {
          c.dispose();
        }
      };
    }, []);

    void onDestination(int index) {
      final tab = _HomeTab.values[index];
      if (tab != selectedTab) {
        tab.go(context);
        return;
      }
      activeController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeOutCirc,
      );
    }

    return AppNavigationScaffold(
      section: StartupSection.mangaDex,
      restorationId: 'md_home_restore',
      destinations: [for (final tab in _HomeTab.values) tab.destination(t)],
      selectedIndex: selectedTab.index,
      onDestinationSelected: onDestination,
      floatingActionButton: switch (selectedTab) {
        _HomeTab.feed || _HomeTab.history => ListenableBuilder(
          listenable: attachments,
          builder: (context, _) => ScrollToTopFab(
            controller: activeController,
            // During a tab transition the outgoing page's scroll view is
            // attached too, at an unrelated offset.
            visibleCondition: () => activeController.positions.length == 1,
          ),
        ),
        _HomeTab.lists => const MangaDexNewListFab(),
        _HomeTab.front || _HomeTab.library => null,
      },
      child: DefaultScrollController(
        controller: activeController,
        child: child,
      ),
    );
  }
}
