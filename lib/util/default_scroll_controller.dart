import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gagaku/util/ui.dart';

/// Provides a home shell's [ScrollController] to the tab page below it.
///
/// Used instead of [PrimaryScrollController], which every route overrides with
/// its own.
class DefaultScrollController extends InheritedWidget {
  const DefaultScrollController({
    super.key,
    required this.controller,
    required super.child,
  });

  final ScrollController controller;

  static ScrollController of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<DefaultScrollController>();
    assert(scope != null, 'No DefaultScrollController found above $context');
    return scope!.controller;
  }

  @override
  bool updateShouldNotify(DefaultScrollController oldWidget) =>
      controller != oldWidget.controller;
}

/// The scroll state of a home shell's selected tab; see [useHomeTabScroll].
class HomeTabScroll {
  const HomeTabScroll._(this.controller, this._attachments);

  final ScrollController controller;

  /// Notifies when a scroll view attaches to or detaches from a tab.
  final Listenable _attachments;

  /// Does nothing while the tab shows no scroll view, such as when it is
  /// loading or needs a login.
  void scrollToTop() {
    if (!controller.hasClients) return;
    controller.animateTo(
      0.0,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutCirc,
    );
  }
}

/// Keeps one [ScrollController] per home shell tab and returns the one for
/// [selectedTab].
HomeTabScroll useHomeTabScroll<T>(T selectedTab) {
  final context = useContext();
  final controllers = useRef<Map<T, ScrollController>>({});
  final attachments = useValueNotifier(0);

  // Scroll views attach and detach while the tree is being built, and
  // controllers don't notify about it.
  void onAttachmentChanged(ScrollPosition _) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) attachments.value++;
    });
  }

  useEffect(() {
    return () {
      for (final c in controllers.value.values) {
        c.dispose();
      }
    };
  }, []);

  final controller = controllers.value.putIfAbsent(
    selectedTab,
    () => ScrollController(
      onAttach: onAttachmentChanged,
      onDetach: onAttachmentChanged,
    ),
  );
  return HomeTabScroll._(controller, attachments);
}

/// A [ScrollToTopFab] for a home shell's selected tab.
class HomeScrollToTopFab extends StatelessWidget {
  const HomeScrollToTopFab({super.key, required this.scroll});

  final HomeTabScroll scroll;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: scroll._attachments,
    builder: (context, _) => ScrollToTopFab(
      controller: scroll.controller,
      // During a tab transition the outgoing page's scroll view is attached
      // too, at an unrelated offset.
      visibleCondition: () => scroll.controller.positions.length == 1,
    ),
  );
}
