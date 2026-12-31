import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gagaku/app_navigation.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/util/default_scroll_controller.dart';
import 'package:gagaku/model/startup_section.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// The home shell's tabs, in navigation bar order.
enum _HomeTab {
  front(GagakuRoute.extension),
  updates(GagakuRoute.extensionUpdates),
  favorites(GagakuRoute.extensionSaved),
  history(GagakuRoute.extensionHistory);

  const _HomeTab(this.path);

  final String path;

  static _HomeTab of(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    return values.firstWhere((tab) => tab.path == path, orElse: () => front);
  }

  void go(BuildContext context) => switch (this) {
    front => const WebSourceFrontRoute().go(context),
    updates => const WebSourceUpdatesRoute().go(context),
    favorites => const WebSourceFavoritesRoute().go(context),
    history => const WebSourceHistoryRoute().go(context),
  };

  NavigationRailDestination destination(Translations tr) {
    final (icon, selectedIcon, label) = switch (this) {
      front => (Icons.home_outlined, Icons.home, tr.webSources.home),
      updates => (Icons.menu_book, null, tr.chapterFeed.latestUpdates),
      favorites => (
        Icons.favorite_border,
        Icons.favorite,
        tr.webSources.favorites,
      ),
      history => (Icons.history, null, tr.history.text),
    };
    return NavigationRailDestination(
      icon: Icon(icon),
      selectedIcon: Icon(selectedIcon ?? icon),
      label: Text(label),
    );
  }
}

class WebSourceHomePage extends HookConsumerWidget {
  const WebSourceHomePage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTab = _HomeTab.of(context);
    final tr = context.t;
    final controllers = useRef<Map<_HomeTab, ScrollController>>({});
    final activeController = controllers.value.putIfAbsent(
      selectedTab,
      () => ScrollController(),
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
      section: StartupSection.webSources,
      restorationId: 'extension_home_restore',
      destinations: [for (final tab in _HomeTab.values) tab.destination(tr)],
      selectedIndex: selectedTab.index,
      onDestinationSelected: onDestination,
      child: DefaultScrollController(
        controller: activeController,
        child: child,
      ),
    );
  }
}
