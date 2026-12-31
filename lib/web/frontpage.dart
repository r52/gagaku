import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/log.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/util/default_scroll_controller.dart';
import 'package:gagaku/util/exception.dart';
import 'package:gagaku/util/ui.dart';
import 'package:gagaku/web/cloudflare_resolution.dart';
import 'package:gagaku/web/extension_browser.dart';
import 'package:gagaku/web/extension_settings.dart';
import 'package:gagaku/web/model/model.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:gagaku/web/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paged_slivers/paged_slivers.dart';

var _nextExtensionHomepageInstanceId = 1;

String _extensionHomepageTimestamp() =>
    DateTime.now().toUtc().toIso8601String();

typedef _SectionItems = AsyncValue<PagedResults<DiscoverSectionItem>>;

typedef _ExtensionHomepageData = ({
  List<DiscoverSection> sections,
  List<_SectionItems> sectionItems,
});

class _ExtensionHomeCard extends ConsumerWidget {
  final WebSourceInfo extensionInfo;

  const _ExtensionHomeCard({super.key, required this.extensionInfo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = context.t;
    final source = extensionInfo;
    final state = ref.watch(extensionSourceProvider(source.id));
    final theme = Theme.of(context);
    final hasSearch = source.hasCapability(SourceIntents.mangaSearch);

    Widget? subtitle;
    Widget? trailing;
    VoidCallback? onTap;

    switch (state) {
      case AsyncData():
        onTap = source.hasCapability(SourceIntents.discoverSections)
            ? () => ExtensionHomeRoute(
                sourceId: source.id,
                source: source,
              ).push(context)
            : null;
        trailing = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasSearch)
              _ExtensionHomeSearchButton(source: source, enabled: true),
            _ExtensionHomeActionMenu(source: source, canReload: true),
          ],
        );
      case AsyncLoading():
        subtitle = const Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 100,
            height: 2,
            child: LinearProgressIndicator(
              borderRadius: BorderRadius.all(Radius.circular(2)),
            ),
          ),
        );
        trailing = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasSearch)
              _ExtensionHomeSearchButton(source: source, enabled: false),
            _ExtensionHomeActionMenu(source: source, canReload: false),
          ],
        );
      case AsyncError(:final error):
        final cloudflareMessage = cloudflareErrorMessage(tr, error);
        final requiresCloudflare = cloudflareMessage != null;
        subtitle = Text(
          cloudflareMessage ?? error.toString(),
          style: TextStyle(color: theme.colorScheme.error),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        );
        trailing = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (requiresCloudflare)
              CloudflareResolutionButton(source: source, compact: true)
            else
              _ExtensionHomeRetryButton(source: source),
            _ExtensionHomeActionMenu(
              source: source,
              canReload: true,
              includeReload: false,
              includeWebsite: !requiresCloudflare,
            ),
          ],
        );
    }

    return Card(
      child: ListTile(
        leading: source.icon.isNotEmpty
            ? Image.network(source.icon, width: 36, height: 36)
            : const Icon(Icons.rss_feed),
        title: Text(source.name),
        subtitle: subtitle,
        onTap: onTap,
        trailing: trailing,
      ),
    );
  }
}

class _ExtensionHomeSearchButton extends StatelessWidget {
  final WebSourceInfo source;
  final bool enabled;

  const _ExtensionHomeSearchButton({
    required this.source,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return IconButton(
      icon: const Icon(Icons.search),
      onPressed: enabled
          ? () => ExtensionSearchRoute(initialSource: source).push(context)
          : null,
      tooltip: tr.search.arg(arg: source.name),
    );
  }
}

class _ExtensionHomeRetryButton extends ConsumerWidget {
  final WebSourceInfo source;

  const _ExtensionHomeRetryButton({required this.source});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = context.t;
    return IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () =>
          ref.invalidate(extensionSourceProvider(source.id), asReload: true),
      tooltip: tr.ui.retry,
    );
  }
}

class _ExtensionHomeActionMenu extends ConsumerWidget {
  final WebSourceInfo source;
  final bool canReload;
  final bool includeReload;
  final bool includeWebsite;

  const _ExtensionHomeActionMenu({
    required this.source,
    required this.canReload,
    this.includeReload = true,
    this.includeWebsite = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = context.t;
    final hasWebsite = source.baseUrl?.isNotEmpty == true;
    final hasSettings = source.hasCapability(SourceIntents.settingsUI);
    final menuChildren = [
      if (includeReload)
        MenuItemButton(
          leadingIcon: const Icon(Icons.refresh),
          onPressed: canReload
              ? () => ref.invalidate(
                  extensionSourceProvider(source.id),
                  asReload: true,
                )
              : null,
          child: Text(tr.webSources.source.reload),
        ),
      if (hasWebsite && includeWebsite)
        MenuItemButton(
          leadingIcon: const Icon(Icons.public),
          onPressed: () => Navigator.of(context).push(
            SlideTransitionRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  ExtensionBrowserPage(source: source),
            ),
          ),
          child: Text(tr.webSources.source.openWebsite),
        ),
      if (hasSettings)
        MenuItemButton(
          leadingIcon: const Icon(Icons.settings),
          onPressed: () => Navigator.of(context).push(
            SlideTransitionRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  ExtensionSettingsPage(source: source),
            ),
          ),
          child: Text(tr.webSources.source.settings),
        ),
    ];

    if (menuChildren.isEmpty) {
      return const SizedBox.shrink();
    }

    return MenuAnchor(
      builder: (context, controller, child) => IconButton(
        icon: const Icon(Icons.more_vert),
        tooltip: MaterialLocalizations.of(context).showMenuTooltip,
        onPressed: () {
          if (controller.isOpen) {
            controller.close();
          } else {
            controller.open();
          }
        },
      ),
      menuChildren: menuChildren,
    );
  }
}

class WebSourceFrontPage extends ConsumerWidget {
  const WebSourceFrontPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = context.t;
    final scrollController = DefaultScrollController.of(context);

    final installed = ref.watch(
      installedSourcesProvider.select(
        (value) => switch (value) {
          AsyncValue(value: final data?) => data,
          _ => <WebSourceInfo>[],
        },
      ),
    );

    final homepageSources = <WebSourceInfo>[];

    for (final source in installed) {
      if (source.hasCapability(SourceIntents.mangaChapters)) {
        homepageSources.add(source);
      }
    }

    return RefreshIndicator(
      onRefresh: () async {
        // Invalidate all loaded sources
        ref.invalidate(extensionSourceProvider, asReload: true);
        return;
      },
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        scrollBehavior: const MouseTouchScrollBehavior(),
        controller: scrollController,
        slivers: [
          const WebSourceSliverAppBar(),
          SliverAppBar(
            automaticallyImplyLeading: false,
            primary: false,
            pinned: true,
            title: Text(
              tr.webSources.homepages,
              style: CommonTextStyles.twentyfour,
            ),
          ),
          if (homepageSources.isEmpty)
            SliverToBoxAdapter(
              child: Center(child: Text(tr.webSources.noSourcesWarning)),
            ),
          if (homepageSources.isNotEmpty)
            SliverList.builder(
              itemCount: homepageSources.length,
              itemBuilder: (context, index) {
                final item = homepageSources[index];

                return _ExtensionHomeCard(
                  key: ValueKey(item.id),
                  extensionInfo: item,
                );
              },
            ),
          const SliverFabSpacer(),
        ],
      ),
    );
  }
}

class ExtensionHomePage extends StatelessWidget {
  const ExtensionHomePage({super.key, required this.sourceId, this.source});

  final String sourceId;
  final WebSourceInfo? source;

  @override
  Widget build(BuildContext context) {
    if (source != null) {
      return ExtensionHomeWidget(source: source!);
    }

    return DataProviderWhenWidget(
      provider: getExtensionFromIdProvider(sourceId),
      loadingBuilder: (context, progress) => Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: Center(child: LoadingIndicator(value: progress?.toDouble())),
      ),
      errorBuilder: (context, child, _, _) => Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: child,
      ),
      builder: (context, data) {
        return ExtensionHomeWidget(source: data);
      },
    );
  }
}

class _ExtensionOperationError extends StatelessWidget {
  const _ExtensionOperationError({
    required this.source,
    required this.error,
    required this.stackTrace,
    required this.onRetry,
    required this.onResolved,
  });

  final WebSourceInfo source;
  final Object error;
  final StackTrace stackTrace;
  final VoidCallback onRetry;
  final VoidCallback onResolved;

  @override
  Widget build(BuildContext context) {
    final cloudflareMessage = cloudflareErrorMessage(context.t, error);
    if (cloudflareMessage == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text('$error'), Text(stackTrace.toString())],
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(cloudflareMessage, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(context.t.ui.retry),
              ),
              CloudflareResolutionButton(
                source: source,
                onResolved: onResolved,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The error of a single homepage section, shown in place of its items.
class _DiscoverSectionError extends StatelessWidget {
  const _DiscoverSectionError({
    required this.source,
    required this.error,
    required this.stackTrace,
    required this.onRetry,
    required this.onResolved,
  });

  final WebSourceInfo source;
  final Object error;
  final StackTrace stackTrace;
  final VoidCallback onRetry;
  final VoidCallback onResolved;

  @override
  Widget build(BuildContext context) {
    if (isCloudflareBypassError(error)) {
      return _ExtensionOperationError(
        source: source,
        error: error,
        stackTrace: stackTrace,
        onRetry: onRetry,
        onResolved: onResolved,
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12.0,
        children: [
          Text(
            '$error',
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(context.t.ui.retry),
          ),
        ],
      ),
    );
  }
}

class ExtensionHomeWidget extends HookConsumerWidget {
  final WebSourceInfo source;

  const ExtensionHomeWidget({super.key, required this.source});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = context.t;
    final theme = Theme.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    const style = CommonTextStyles.twentyfour;
    final controller = useScrollController();
    final refresh = useState(0);
    final instanceId = useMemoized(() => _nextExtensionHomepageInstanceId++);
    final activeLoadId = useRef(0);
    final disposed = useRef(false);
    useEffect(() {
      return () {
        disposed.value = true;
        activeLoadId.value++;
        debugPrint(
          'ExtensionHomepage(${source.id}) time='
          '${_extensionHomepageTimestamp()} disposed instance=$instanceId',
        );
      };
    }, [source.id, instanceId]);
    final homepageFuture = useMemoized<Future<_ExtensionHomepageData?>>(() async {
      final loadId = ++activeLoadId.value;
      final notifier = ref.read(extensionSourceProvider(source.id).notifier);
      var stage = 'sections';

      bool isCurrentLoad() {
        if (disposed.value || activeLoadId.value != loadId) {
          return false;
        }
        return identical(
          ref.read(extensionSourceProvider(source.id).notifier),
          notifier,
        );
      }

      bool abandonIfStale() {
        if (isCurrentLoad()) {
          return false;
        }
        debugPrint(
          'ExtensionHomepage(${source.id}) time='
          '${_extensionHomepageTimestamp()} '
          'abandoned instance=$instanceId '
          'load=$loadId stage=$stage',
        );
        return true;
      }

      debugPrint(
        'ExtensionHomepage(${source.id}) time=${_extensionHomepageTimestamp()} '
        'start instance=$instanceId '
        'load=$loadId',
      );
      try {
        final sections = await notifier.getDiscoverSections();
        if (abandonIfStale()) {
          return null;
        }
        debugPrint(
          'ExtensionHomepage(${source.id}) time='
          '${_extensionHomepageTimestamp()} sections instance=$instanceId '
          'load=$loadId '
          'count=${sections.length}',
        );

        final sectionItems = <_SectionItems>[];
        for (final (index, section) in sections.indexed) {
          stage = 'section[$index:${section.id}]';
          debugPrint(
            'ExtensionHomepage(${source.id}) time='
            '${_extensionHomepageTimestamp()} section start '
            'instance=$instanceId load=$loadId '
            'index=$index '
            'section=${section.id}',
          );
          final PagedResults<DiscoverSectionItem> results;
          try {
            results = await notifier.getDiscoverSectionItems(section, null);
          } catch (error, stackTrace) {
            // A challenge blocks every section and needs a single solve, so it
            // fails the whole page.
            if (isCloudflareBypassError(error)) rethrow;
            if (abandonIfStale()) {
              return null;
            }
            logger.e(
              'ExtensionHomepage(${source.id}) section failed '
              'index=$index section=${section.id}',
              error: error,
              stackTrace: stackTrace,
            );
            sectionItems.add(AsyncError(error, stackTrace));
            continue;
          }
          if (abandonIfStale()) {
            return null;
          }
          sectionItems.add(AsyncData(results));
          debugPrint(
            'ExtensionHomepage(${source.id}) time='
            '${_extensionHomepageTimestamp()} section success '
            'instance=$instanceId load=$loadId '
            'index=$index '
            'section=${section.id} items=${results.items.length} '
            'hasMetadata=${results.metadata != null}',
          );
        }

        stage = 'complete';
        debugPrint(
          'ExtensionHomepage(${source.id}) time='
          '${_extensionHomepageTimestamp()} success instance=$instanceId '
          'load=$loadId '
          'sections=${sections.length}',
        );
        return (sections: sections, sectionItems: sectionItems);
      } catch (error, stackTrace) {
        if (abandonIfStale()) {
          return null;
        }
        debugPrint(
          'ExtensionHomepage(${source.id}) time='
          '${_extensionHomepageTimestamp()} failed instance=$instanceId '
          'load=$loadId stage=$stage '
          'errorType=${error.runtimeType} error=$error',
        );
        Error.throwWithStackTrace(error, stackTrace);
      }
    }, [source.id, refresh.value]);
    final homepageSnapshot = useFuture(homepageFuture, preserveState: false);

    // Results of retried sections by index, replacing those of the same load.
    final retriedNotifier = useValueNotifier(const <int, _SectionItems>{}, [
      homepageFuture,
    ]);
    final retriedSections = useValueListenable(retriedNotifier);

    Future<void> retrySection(int index, DiscoverSection section) async {
      final loadId = activeLoadId.value;
      retriedNotifier.value = {
        ...retriedNotifier.value,
        index: const AsyncLoading(),
      };
      final result = await AsyncValue.guard(
        () => ref
            .read(extensionSourceProvider(source.id).notifier)
            .getDiscoverSectionItems(section, null),
      );
      // The notifier is replaced by each load and disposed with the page.
      if (disposed.value || activeLoadId.value != loadId) return;
      if (result case AsyncError(:final error, :final stackTrace)) {
        logger.e(
          'ExtensionHomepage(${source.id}) section retry failed '
          'index=$index section=${section.id}',
          error: error,
          stackTrace: stackTrace,
        );
      }
      retriedNotifier.value = {...retriedNotifier.value, index: result};
    }

    final slivers = <Widget>[];

    if (homepageSnapshot.hasError) {
      final error = homepageSnapshot.error!;
      final stackTrace = homepageSnapshot.stackTrace!;

      Styles.showSnackBar(messenger, content: '$error');

      slivers.add(
        SliverToBoxAdapter(
          child: _ExtensionOperationError(
            source: source,
            error: error,
            stackTrace: stackTrace,
            onRetry: () => refresh.value++,
            onResolved: () => refresh.value++,
          ),
        ),
      );
    } else if (homepageSnapshot.connectionState == ConnectionState.waiting ||
        !homepageSnapshot.hasData) {
      slivers.add(
        const SliverToBoxAdapter(child: Center(child: LoadingIndicator())),
      );
    }

    if (homepageSnapshot.data case (
      sections: final sections,
      sectionItems: final sectionItems,
    )) {
      final homepageWidgets = <Widget>[];
      for (final (idx, section) in sections.indexed) {
        final PagedResults<DiscoverSectionItem> sectionResults;
        switch (retriedSections[idx] ?? sectionItems[idx]) {
          case AsyncData(:final value):
            sectionResults = value;
          case AsyncError(:final error, :final stackTrace):
            homepageWidgets
              ..add(Center(child: Text(section.title, style: style)))
              ..add(
                _DiscoverSectionError(
                  source: source,
                  error: error,
                  stackTrace: stackTrace,
                  onRetry: () => retrySection(idx, section),
                  onResolved: () => refresh.value++,
                ),
              );
            continue;
          case AsyncLoading():
            homepageWidgets
              ..add(Center(child: Text(section.title, style: style)))
              ..add(const Center(child: LoadingIndicator()));
            continue;
        }
        if (sectionResults.metadata != null) {
          homepageWidgets.add(
            TextButton.icon(
              onPressed: () {
                nav.push(
                  SlideTransitionRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        _DiscoverSectionPage(source: source, section: section),
                  ),
                );
              },
              label: Text(section.title, style: style),
              icon: const Icon(Icons.arrow_forward),
              iconAlignment: IconAlignment.end,
            ),
          );
        } else {
          homepageWidgets.add(Center(child: Text(section.title, style: style)));
        }

        if (section.type != DiscoverSectionType.genres) {
          final mangas = sectionResults.items
              .map((e) => HistoryLink.fromDiscoverySectionItem(source, e))
              .toList();
          homepageWidgets.add(MangaCarousel(items: mangas));
        } else {
          homepageWidgets.add(
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 256),
                child: CarouselView(
                  itemExtent: 180,
                  shrinkExtent: 180,
                  enableSplash: true,
                  onTap: (idx) {
                    final element = sectionResults.items.elementAt(
                      idx,
                    ) as GenresCarouselItem;

                    ExtensionSearchRoute(
                      initialSource: source,
                      query: element.searchQuery,
                    ).push(context);
                  },
                  children: [
                    for (final item in sectionResults.items)
                      ColoredBox(
                        color: theme.colorScheme.primaryContainer,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.theater_comedy, size: 32.0),
                              Text(
                                (item as GenresCarouselItem).name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.clip,
                                softWrap: false,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }
      }

      if (homepageWidgets.isNotEmpty) {
        slivers.add(
          SliverList.separated(
            itemCount: homepageWidgets.length,
            itemBuilder: (context, index) {
              return homepageWidgets[index];
            },
            separatorBuilder: (context, index) => const SizedBox(height: 10.0),
          ),
        );
      }
    }

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () {
          refresh.value++;
          return Future<void>.value();
        },
        child: ScrollConfiguration(
          behavior: const MouseTouchScrollBehavior(),
          child: CustomScrollView(
            scrollBehavior: const MouseTouchScrollBehavior(),
            physics: const AlwaysScrollableScrollPhysics(),
            controller: controller,
            slivers: [
              PageSliverAppBar(
                title: source.name,
                actions: [
                  OverflowBar(
                    spacing: 0.0,
                    children: [
                      if (source.hasCapability(SourceIntents.mangaSearch))
                        IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: () =>
                              ExtensionSearchRoute(initialSource: source)
                                  .push(context),
                          tooltip: tr.search.arg(arg: source.name),
                        ),
                      if (source.hasCapability(SourceIntents.settingsUI))
                        IconButton(
                          icon: const Icon(Icons.settings),
                          onPressed: () => nav.push(
                            SlideTransitionRouteBuilder(
                              pageBuilder: (
                                context,
                                animation,
                                secondaryAnimation,
                              ) => ExtensionSettingsPage(source: source),
                            ),
                          ),
                          tooltip: tr.webSources.source.settings,
                        ),
                    ],
                  ),
                ],
              ),
              ...slivers,
            ],
          ),
        ),
      ),
      floatingActionButton: ScrollToTopFab(controller: controller),
    );
  }
}

class _DiscoverSectionPage extends StatefulHookConsumerWidget {
  const _DiscoverSectionPage({required this.source, required this.section});

  final WebSourceInfo source;
  final DiscoverSection section;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      __DiscoverSectionPageState();
}

class __DiscoverSectionPageState extends ConsumerState<_DiscoverSectionPage> {
  late final _pagingController = PagedController<WebPageCursor, HistoryLink>(
    firstKey: null,
    fetchPage: (cursor) async {
      final results = await ref
          .read(extensionSourceProvider(widget.source.id).notifier)
          .getDiscoverSectionItems(widget.section, cursor?.metadata);

      return webPageResult(
        results.items
            .map((e) => HistoryLink.fromDiscoverySectionItem(widget.source, e))
            .toList(),
        results.metadata,
      );
    },
  );

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = useScrollController();

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _pagingController.refresh,
        child: WebMangaListWidget(
          physics: const AlwaysScrollableScrollPhysics(),
          controller: controller,
          showToggle: false,
          leading: [PageSliverAppBar(title: widget.section.title)],
          children: [
            WebMangaListViewSliver(
              controller: _pagingController,
              showFavoriteButton: true,
              showRemoveButton: false,
              showSearchButton: false,
            ),
            const SliverFabSpacer(),
          ],
        ),
      ),
      floatingActionButton: ScrollToTopFab(controller: controller),
    );
  }
}

class MangaCarousel extends StatelessWidget {
  const MangaCarousel({super.key, required this.items});

  final List<HistoryLink> items;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 256),
        child: CarouselView(
          itemExtent: 180,
          shrinkExtent: 180,
          enableSplash: false,
          children: [
            for (final item in items)
              GridMangaItem(
                link: item,
                showFavoriteButton: true,
                showRemoveButton: false,
                showSearchButton: false,
              ),
          ],
        ),
      ),
    );
  }
}
