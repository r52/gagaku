import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/mangadex/model/config.dart';
import 'package:gagaku/mangadex/model/model.dart';
import 'package:gagaku/model/config.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/model/types.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/reader/model/config.dart';
import 'package:gagaku/settings/convert.dart';
import 'package:gagaku/web/model/config.dart';
import 'package:gagaku/web/model/model.dart';
import 'package:gagaku/web/model/tracking_types.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  group('GagakuDataCodec', () {
    late Store store;
    late GagakuDataCodec codec;

    setUpAll(() {
      store = Store(
        getObjectBoxModel(),
        directory: 'memory:gagaku_data_codec_test_db',
      );
      GagakuData().store = store;
      codec = GagakuDataCodec(store: store);
    });

    setUp(() {
      _clearAllEntities(store);
    });

    tearDownAll(() {
      store.close();
    });

    test('declares every entity in the generated ObjectBox model', () {
      final generatedTypes = getObjectBoxModel().bindings.keys.toSet();

      expect(GagakuDataCodec.objectBoxEntityTypes, generatedTypes);
    });

    test('round-trips all ObjectBox entities with fictional data', () async {
      _seedAllEntities(store);

      final exported = await codec.export();
      expect(exported, isNot(contains('version')));
      expect(
        exported['gagaku'],
        isNot(anyOf(contains('lastUpdateCheck'), contains('ignoredUpdates'))),
      );

      _clearAllEntities(store);
      await codec.import(exported);

      final gagaku = store.box<GagakuConfig>().getAll().single;
      expect(gagaku.themeMode, ThemeMode.dark);
      expect(gagaku.theme, GagakuTheme.blue);

      final reader = store.box<ReaderConfig>().getAll().single;
      expect(reader.showProgressBar, isTrue);
      expect(reader.precacheCount, 7);

      final mangadex = store.box<MangaDexConfig>().getAll().single;
      expect(mangadex.dataSaver, isTrue);
      expect(mangadex.groupBlacklist, {'synthetic-group'});
      expect(store.box<MangaDexHistoryDB>().getAll().single.queue, [
        '00000000-0000-0000-0000-000000000001',
      ]);

      final webConfig = store.box<ExtensionConfig>().getAll().single;
      expect(webConfig.preserveHistory, isFalse);
      expect(webConfig.categoriesToUpdate, ['synthetic-category']);

      final stateRows = store.box<ExtensionStateDB>().getAll();
      expect(stateRows, hasLength(2));
      expect(stateRows.singleWhere((row) => !row.secure).state, {
        'synthetic-extension': {'setting': 'fictional'},
      });
      expect(stateRows.singleWhere((row) => row.secure).state, {
        'synthetic-extension': {'credential': 'synthetic-secret'},
      });

      expect(store.box<ReadMarkersDB>().getAll().single.markers, {
        'synthetic-extension/synthetic-series': {'synthetic-chapter'},
      });

      final link = store.box<HistoryLink>().getAll().single;
      expect(link.title, 'Synthetic Series');
      expect(
        link.series,
        const WebSeriesRef.extension(
          sourceId: 'synthetic-extension',
          mangaId: 'synthetic-series',
        ),
      );

      final lists = store.box<WebFavoritesList>().getAll();
      expect(lists, hasLength(2));
      expect(
        lists.singleWhere((list) => list.id == historyListUUID).list.single.url,
        link.url,
      );
      expect(
        lists
            .singleWhere((list) => list.id == 'synthetic-favorites')
            .list
            .single
            .url,
        link.url,
      );

      final source = store.box<WebSourceInfo>().getAll().single;
      expect(source.id, 'synthetic-extension');
      expect(source.name, 'Synthetic Extension');

      final repo = store.box<RepoInfo>().getAll().single;
      expect(repo.name, 'Synthetic Repository');
      expect(repo.url, 'https://example.invalid/repository');

      final trackerLink = store.box<TrackerLink>().getAll().single;
      expect(trackerLink.trackerId, 'synthetic-tracker');
      expect(trackerLink.series, _syntheticTrackedSeries);
      expect(trackerLink.trackedManga.mangaInfo.primaryTitle, 'Tracked Entry');
    });

    test('exports and imports when history was never written', () async {
      final link = HistoryLink.fromSeries(
        title: 'Synthetic Favorite',
        series: const WebSeriesRef.extension(
          sourceId: 'synthetic-extension',
          mangaId: 'synthetic-favorite',
        ),
      );
      store.box<HistoryLink>().put(link);
      store.box<WebFavoritesList>().put(
        WebFavoritesList(id: 'synthetic-favorites', name: 'Synthetic')
          ..list.add(link),
      );

      final exported = await codec.export();
      expect(exported['web_history'], isEmpty);

      _clearAllEntities(store);
      await codec.import(exported);

      final lists = store.box<WebFavoritesList>().getAll();
      expect(
        lists.singleWhere((list) => list.id == historyListUUID).list,
        isEmpty,
      );
      expect(
        lists
            .singleWhere((list) => list.id == 'synthetic-favorites')
            .list
            .single
            .url,
        link.url,
      );
    });

    test('reports no changed sources when importing its own export', () async {
      _seedAllEntities(store);
      final exported = await codec.export();

      Set<String>? refreshed;
      final changed = await codec.import(
        exported,
        refresh: (ids) => refreshed = ids,
      );

      expect(changed, isEmpty);
      expect(refreshed, isEmpty);
    });

    test('reports sources whose row or extension state changed', () async {
      WebSourceInfo source(
        String id, {
        String repo = 'https://example.invalid',
      }) => WebSourceInfo(id: id, name: id, repo: repo, icon: '');

      store.box<WebSourceInfo>().putMany([
        source('unchanged'),
        source('moved'),
        source('removed'),
      ]);
      store.box<ExtensionStateDB>().putMany([
        ExtensionStateDB(
          state: {
            'unchanged': {'a': 1, 'b': 2},
            'state-changed': {'value': 'before'},
          },
        ),
        ExtensionStateDB(
          secure: true,
          state: {
            'secure-changed': {'token': 'before'},
          },
        ),
      ]);

      Set<String>? refreshed;
      final changed = await codec.import({
        'ext-installed-sources': [
          source('unchanged').toJson(),
          source('moved', repo: 'https://example.invalid/other').toJson(),
          source('added').toJson(),
        ],
        'extension-state': {
          // Same content in a different key order is not a change.
          'unchanged': {'b': 2, 'a': 1},
          'state-changed': {'value': 'after'},
        },
        'extension-secure-state': {
          'secure-changed': {'token': 'after'},
        },
      }, refresh: (ids) => refreshed = ids);

      const expected = {
        'moved',
        'removed',
        'added',
        'state-changed',
        'secure-changed',
      };
      expect(changed, expected);
      expect(refreshed, expected);
    });

    test('ignores extension state the payload does not replace', () async {
      final info = WebSourceInfo(
        id: 'kept',
        name: 'Kept',
        repo: 'https://example.invalid',
        icon: '',
      );
      store.box<WebSourceInfo>().put(info);
      store.box<ExtensionStateDB>().put(
        ExtensionStateDB(
          state: {
            'kept': {'value': 'local'},
          },
        ),
      );

      final changed = await codec.import({
        'ext-installed-sources': [info.toJson()],
      });

      expect(changed, isEmpty);
      expect(store.box<ExtensionStateDB>().getAll().single.state['kept'], {
        'value': 'local',
      });
    });

    test('rolls back every entity change when import fails', () async {
      store.box<GagakuConfig>().put(GagakuConfig(theme: GagakuTheme.lime));
      store.box<WebSourceInfo>().put(
        WebSourceInfo(
          id: 'baseline-extension',
          name: 'Baseline Extension',
          repo: 'https://example.invalid/baseline-repository',
          icon: '',
        ),
      );
      store.box<RepoInfo>().put(
        RepoInfo(
          name: 'Baseline Repository',
          url: 'https://example.invalid/baseline-repository',
        ),
      );
      store.box<TrackerLink>().put(_syntheticTrackerLink());

      var refreshed = false;
      final malformed = <String, dynamic>{
        'gagaku': GagakuConfig(theme: GagakuTheme.blue).toJson(),
        'ext-installed-sources': <dynamic>[],
        'ext-repo-list': <dynamic>[],
        'link-cache': <dynamic>[42],
        'tracker-links': <dynamic>[],
      };

      await expectLater(
        codec.import(malformed, refresh: (_) => refreshed = true),
        throwsA(anything),
      );

      expect(refreshed, isFalse);
      expect(store.box<GagakuConfig>().getAll().single.theme, GagakuTheme.lime);
      expect(
        store.box<WebSourceInfo>().getAll().single.id,
        'baseline-extension',
      );
      expect(store.box<RepoInfo>().getAll().single.name, 'Baseline Repository');
      expect(store.box<HistoryLink>().count(), 0);
      expect(store.box<WebFavoritesList>().count(), 0);
      expect(store.box<TrackerLink>().count(), 1);
    });

    test('refresh callback makes cached provider state visible', () async {
      store.box<GagakuConfig>().put(GagakuConfig(theme: GagakuTheme.lime));
      store.box<ExtensionStateDB>().put(
        ExtensionStateDB(
          state: {
            'synthetic-extension': {'value': 'before'},
          },
        ),
      );
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(gagakuSettingsProvider).theme, GagakuTheme.lime);
      final extensionState = container.read(extensionStateRepositoryProvider);
      expect(extensionState.get('synthetic-extension'), {'value': 'before'});

      await codec.import({
        'gagaku': GagakuConfig(theme: GagakuTheme.blue).toJson(),
        'extension-state': {
          'synthetic-extension': {'value': 'after'},
        },
      }, refresh: (_) => container.invalidate(gagakuSettingsProvider));

      expect(container.read(gagakuSettingsProvider).theme, GagakuTheme.blue);
      // Extension state is read from its row, so it needs no refresh.
      expect(extensionState.get('synthetic-extension'), {'value': 'after'});
    });
  });
}

const _syntheticTrackedSeries = TrackedSeriesRef.web(
  WebSeriesRef.extension(
    sourceId: 'synthetic-extension',
    mangaId: 'synthetic-series',
  ),
);

TrackerLink _syntheticTrackerLink() => TrackerLink.create(
  trackerId: 'synthetic-tracker',
  series: _syntheticTrackedSeries,
  trackedManga: const SourceManga(
    mangaId: 'synthetic-entry',
    mangaInfo: MangaInfo(
      thumbnailUrl: 'https://example.invalid/tracked.jpg',
      synopsis: '',
      primaryTitle: 'Tracked Entry',
      secondaryTitles: [],
      contentRating: ContentRating.EVERYONE,
    ),
  ),
  now: DateTime.utc(2026, 1, 1),
);

void _seedAllEntities(Store store) {
  store.box<GagakuConfig>().put(
    GagakuConfig(themeMode: ThemeMode.dark, theme: GagakuTheme.blue),
  );
  store.box<ReaderConfig>().put(
    ReaderConfig(showProgressBar: true, precacheCount: 7),
  );
  store.box<MangaDexConfig>().put(
    MangaDexConfig(dataSaver: true, groupBlacklist: {'synthetic-group'}),
  );
  store.box<MangaDexHistoryDB>().put(
    MangaDexHistoryDB(queue: const ['00000000-0000-0000-0000-000000000001']),
  );
  store.box<ExtensionConfig>().put(
    ExtensionConfig(
      categoriesToUpdate: ['synthetic-category'],
      preserveHistory: false,
    ),
  );
  store.box<ExtensionStateDB>().putMany([
    ExtensionStateDB(
      state: {
        'synthetic-extension': {'setting': 'fictional'},
      },
    ),
    ExtensionStateDB(
      secure: true,
      state: {
        'synthetic-extension': {'credential': 'synthetic-secret'},
      },
    ),
  ]);
  store.box<ReadMarkersDB>().put(
    ReadMarkersDB(
      markers: {
        'synthetic-extension/synthetic-series': {'synthetic-chapter'},
      },
    ),
  );

  final link = HistoryLink(
    title: 'Synthetic Series',
    url: 'synthetic-extension/synthetic-series',
    cover: 'https://example.invalid/cover.jpg',
    series: const WebSeriesRef.extension(
      sourceId: 'synthetic-extension',
      mangaId: 'synthetic-series',
    ),
    lastAccessed: DateTime.utc(2026, 1, 1),
  );
  store.box<HistoryLink>().put(link);

  final history = WebFavoritesList(
    id: historyListUUID,
    name: 'Synthetic History',
  )..list.add(link);
  final favorites = WebFavoritesList(
    id: 'synthetic-favorites',
    name: 'Synthetic Favorites',
    sortOrder: 1,
  )..list.add(link);
  store.box<WebFavoritesList>().putMany([history, favorites]);

  store.box<WebSourceInfo>().put(
    WebSourceInfo(
      id: 'synthetic-extension',
      name: 'Synthetic Extension',
      repo: 'https://example.invalid/repository',
      baseUrl: 'https://example.invalid',
      icon: 'https://example.invalid/icon.png',
    ),
  );
  store.box<RepoInfo>().put(
    RepoInfo(
      name: 'Synthetic Repository',
      url: 'https://example.invalid/repository',
    ),
  );
  store.box<TrackerLink>().put(_syntheticTrackerLink());
}

void _clearAllEntities(Store store) {
  store.box<WebFavoritesList>().removeAll();
  store.box<HistoryLink>().removeAll();
  store.box<GagakuConfig>().removeAll();
  store.box<ReaderConfig>().removeAll();
  store.box<MangaDexConfig>().removeAll();
  store.box<MangaDexHistoryDB>().removeAll();
  store.box<ExtensionConfig>().removeAll();
  store.box<ExtensionStateDB>().removeAll();
  store.box<ReadMarkersDB>().removeAll();
  store.box<WebSourceInfo>().removeAll();
  store.box<RepoInfo>().removeAll();
  store.box<TrackerLink>().removeAll();
}
