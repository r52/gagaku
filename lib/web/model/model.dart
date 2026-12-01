import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gagaku/log.dart';
import 'package:gagaku/model/cache.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/model/singleton_row.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/util/exception.dart';
import 'package:gagaku/util/http.dart';
import 'package:gagaku/util/riverpod.dart';
import 'package:gagaku/util/util.dart';
import 'package:gagaku/web/model/cloudflare.dart';
import 'package:gagaku/web/model/config.dart';
import 'package:gagaku/web/model/extension_repository.dart';
import 'package:gagaku/web/model/extension_runtime.dart';
import 'package:gagaku/web/model/fjs_extension_runtime.dart';
import 'package:gagaku/web/model/link_resolver.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:native_dio_adapter/native_dio_adapter.dart' hide URLRequest;
import 'package:pool/pool.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'model.g.dart';

const historyListUUID = 'd6f79229-6f8e-4872-9610-5200a54aef8f';
final _extensionSourceInitPool = Pool(2);

void openWebSource(BuildContext context, ResolvedWebLink link) {
  final initialChapter = link.initialChapter;
  if (initialChapter != null) {
    switch (initialChapter.series) {
      case ProxySeriesRef(:final proxyId, :final seriesId):
        ProxyWebSourceReaderRoute(
          proxy: proxyId,
          code: seriesId,
          chapter: initialChapter.chapterId,
          page: '1',
        ).push(context);
      case ExtensionSeriesRef(:final sourceId, :final mangaId):
        ExtensionReaderRoute(
          sourceId: sourceId,
          mangaId: mangaId,
          chapterId: initialChapter.chapterId,
        ).push(context);
    }
    return;
  }

  WebMangaViewRoute(
    sourceId: link.series.sourceId,
    mangaId: link.series.location,
    $extra: link.series,
  ).push(context);
}

String _processReferrer(String? baseUrl) {
  String referrer = baseUrl ?? '';

  if (referrer.isNotEmpty) {
    if (!referrer.startsWith('https://')) {
      referrer = 'https://$referrer';
    }

    if (!referrer.endsWith('/')) {
      referrer = '$referrer/';
    }
  }

  return referrer;
}

@riverpod
Map<String, String> extensionReferrer(Ref ref) {
  final refer = ref.watch(
    installedSourcesProvider.select(
      (value) => switch (value) {
        AsyncValue(value: final data?) => {
          for (final ext in data) ext.id: _processReferrer(ext.baseUrl),
        },
        _ => <String, String>{},
      },
    ),
  );

  return UnmodifiableMapView(refer);
}

@riverpod
Map<String, String> sourceHeaders(Ref ref, String sourceId) {
  final referrers = ref.watch(extensionReferrerProvider);
  final baseReferrer = referrers[sourceId] ?? '';

  // Real sources obtain their initialized runtime's identity in the HTTP client.
  final headers = <String, String>{
    if (sourceId == 'gist') 'user-agent': getUserAgent(),
  };

  if (sourceId != 'gist') {
    headers['x-source-id'] = sourceId;
  }

  if (baseReferrer.isNotEmpty) {
    headers['referer'] = baseReferrer;
  }

  return headers;
}

@Riverpod(keepAlive: true)
WebSourceBroker webSourceBroker(Ref ref) {
  return WebSourceBroker(
    ref: ref,
    cache: ref.watch(cacheProvider),
    dio: ref.watch(webSourceDioProvider),
  );
}

@Riverpod(keepAlive: true)
Dio webSourceDio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      validateStatus: (status) => true,
    ),
  );
  dio.httpClientAdapter = NativeAdapter(
    createCronetEngine: () => createCronetEngine(getUserAgent(false)),
  );
  dio.interceptors
    ..add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers.putIfAbsent('user-agent', getUserAgent);
          handler.next(options);
        },
      ),
    )
    ..add(RateLimitingInterceptor());
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
WebLinkResolver webLinkResolver(Ref ref) {
  return WebLinkResolver(
    extensionExists: (sourceId) async {
      final box = GagakuData().store.box<WebSourceInfo>();
      final query = box.query(WebSourceInfo_.id.equals(sourceId)).build();
      final source = query.findUnique();
      query.close();
      return source != null;
    },
    dio: ref.watch(webSourceDioProvider),
  );
}

/// Caches manga and dispatches source-specific work to privately owned adapters.
///
/// The adapters do not own the shared HTTP client or extension runtimes.
class WebSourceBroker {
  WebSourceBroker({required Ref ref, required this._cache, required Dio dio})
    : _proxy = _ProxyWebSourceAdapter(dio: dio),
      _extension = _ExtensionWebSourceAdapter(ref: ref);

  final CacheManager _cache;
  final _ProxyWebSourceAdapter _proxy;
  final _ExtensionWebSourceAdapter _extension;

  Future<void> invalidateCacheItem(String item) async {
    if (await _cache.exists(item)) {
      await _cache.remove(item);
    }
  }

  Future<void> invalidateAll(String startsWith) async {
    await _cache.invalidateAll(startsWith);
  }

  Future<WebManga?> getManga(WebSeriesRef series) async {
    final key = series.key;
    if (await _cache.exists(key)) {
      logger.d('CacheManager: retrieving entry $key');
      try {
        return _cache.get<WebManga>(key, WebManga.fromJson);
      } catch (e) {
        logger.w('Failed to decode cached WebManga for $key: $e');
        // Fall through to re-fetch
      }
    }

    final manga = await switch (series) {
      ProxySeriesRef() => _proxy.fetchManga(series),
      ExtensionSeriesRef() => _extension.fetchManga(series),
    };

    if (manga != null) {
      const expiry = Duration(days: 1);
      logger.d('CacheManager: caching entry $key for ${expiry.toString()}');
      _cache.put(key, json.encode(manga.toJson()), manga, expiry: expiry);
    }

    return manga;
  }

  Future<ExtensionChapterContent> getExtensionChapterContent(
    ExtensionSeriesRef series,
    Chapter chapter,
  ) => _extension.fetchChapterContent(series, chapter);

  Future<dynamic> getProxyAPI(String path) => _proxy.fetchApiPath(path);
}

class _ProxyWebSourceAdapter {
  _ProxyWebSourceAdapter({required this._dio});

  /// Shared client; [webSourceDioProvider] owns its disposal.
  final Dio _dio;

  Future<WebManga?> fetchManga(ProxySeriesRef series) async {
    final response = await _dio.getUri(
      Uri.parse(
        'https://cubari.moe/read/api/${series.proxyId}/series/${series.seriesId}/',
      ),
    );

    if (response.statusCode == 200) {
      final data = Map<String, dynamic>.from(response.data as Map);
      data['source_type'] = 'cubari';
      return WebManga.fromJson(data);
    }

    logger.d(
      'Failed to download manga data.\n'
      'Server returned response code ${response.statusCode}: '
      '${response.statusMessage}',
    );
    return null;
  }

  Future<dynamic> fetchApiPath(String path) async {
    final response = await _dio.getUri(Uri.parse('https://cubari.moe$path'));

    if (response.statusCode == 200) {
      return response.data;
    }

    throw ApiException(
      message: 'Failed to download API data',
      statusCode: response.statusCode,
      statusMessage: response.statusMessage,
    );
  }
}

/// Resolves provider-owned sources per operation rather than retaining notifiers.
class _ExtensionWebSourceAdapter {
  _ExtensionWebSourceAdapter({required this._ref});

  final Ref _ref;

  Future<WebManga?> fetchManga(ExtensionSeriesRef series) async {
    final provider = extensionSourceProvider(series.sourceId);
    await _ref.readAsync(provider.future);
    return _ref.read(provider.notifier).getManga(series.mangaId);
  }

  Future<ExtensionChapterContent> fetchChapterContent(
    ExtensionSeriesRef series,
    Chapter chapter,
  ) async {
    final provider = extensionSourceProvider(series.sourceId);
    final source = await _ref.readAsync(provider.future);
    final notifier = _ref.read(provider.notifier);
    return ExtensionChapterContent(
      runtime: await notifier.getRuntime(),
      details: await notifier.getChapterDetails(chapter),
      sourceBaseUrl: source.baseUrl,
    );
  }
}

class ExtensionChapterContent {
  const ExtensionChapterContent({
    required this.runtime,
    required this.details,
    required this.sourceBaseUrl,
  });

  final ExtensionRuntime runtime;
  final ChapterDetails details;
  final String? sourceBaseUrl;
}

/// The favorites lists, in display order, and which lists hold each link.
@immutable
class WebFavoritesState {
  const WebFavoritesState._(this.lists, this._listIdsByUrl);

  factory WebFavoritesState.of(List<WebFavoritesList> lists) {
    final listIdsByUrl = <String, Set<int>>{};
    for (final list in lists) {
      for (final link in list.list) {
        (listIdsByUrl[link.url] ??= {}).add(list.dbid);
      }
    }

    return WebFavoritesState._(List.unmodifiable(lists), listIdsByUrl);
  }

  final List<WebFavoritesList> lists;
  final Map<String, Set<int>> _listIdsByUrl;

  /// Database ids of the lists that hold [link].
  Set<int> listIdsOf(HistoryLink link) =>
      UnmodifiableSetView(_listIdsByUrl[link.url] ?? const {});
}

/// The favorites lists, kept current with ObjectBox, including writes from
/// sync imports and backup restores.
@Riverpod(keepAlive: true)
class WebFavorites extends _$WebFavorites {
  static QueryBuilder<WebFavoritesList> _listsQuery(Store store) => store
      .box<WebFavoritesList>()
      .query(WebFavoritesList_.id.notEquals(historyListUUID))
      .order(WebFavoritesList_.sortOrder);

  @override
  WebFavoritesState build() {
    final store = GagakuData().store;

    // Subscribed before the first read so that no write is missed in between.
    final subscription = _listsQuery(store).watch().listen((query) {
      state = WebFavoritesState.of(query.find());
    });
    ref.onDispose(subscription.cancel);

    final query = _listsQuery(store).build();
    try {
      return WebFavoritesState.of(query.find());
    } finally {
      query.close();
    }
  }

  Future<void> add(WebFavoritesList list, HistoryLink link) async {
    link.requireSeries;
    await GagakuData().store.runInTransactionAsync(TxMode.write, (store, _) {
      final linkBox = store.box<HistoryLink>();
      final listBox = store.box<WebFavoritesList>();

      // Add/update link
      link.resolveDb(store: store, copyParams: true);
      linkBox.put(link);

      // Add link to list
      if (list.list.contains(link)) {
        // noop if link already exists
        return;
      }

      list.list.add(link);
      listBox.put(list);
    }, null);
  }

  Future<void> remove(WebFavoritesList list, HistoryLink link) async {
    await GagakuData().store.runInTransactionAsync(TxMode.write, (store, _) {
      final listBox = store.box<WebFavoritesList>();
      link.resolveDb(store: store);

      list.list.remove(link);
      listBox.put(list);
    }, null);
  }

  Future<void> removeFromAll(HistoryLink link) async {
    await GagakuData().store.runInTransactionAsync(TxMode.write, (store, _) {
      final listBox = store.box<WebFavoritesList>();
      link.resolveDb(store: store);

      final listQuery = _listsQuery(store).build();
      final lists = listQuery.find();
      listQuery.close();

      for (final l in lists) {
        l.list.remove(link);
      }

      listBox.putMany(lists);
    }, null);
  }
}

@Riverpod(keepAlive: true)
WebHistoryRepository webHistoryRepository(Ref ref) =>
    WebHistoryRepository(GagakuData().store);

/// Reads and writes the extension history list.
///
/// The history list is a [WebFavoritesList] with the id [historyListUUID]. It
/// is created by the first write that needs it.
class WebHistoryRepository {
  const WebHistoryRepository(this._store);

  static const maxItems = 250;

  final Store _store;

  /// Returns the stored history list, or a new unsaved one.
  ///
  /// Static so that transaction callbacks sent to another isolate do not
  /// capture the repository.
  static WebFavoritesList _historyList(Store store) {
    final query = store
        .box<WebFavoritesList>()
        .query(WebFavoritesList_.id.equals(historyListUUID))
        .build();
    try {
      return query.findUnique() ??
          WebFavoritesList(id: historyListUUID, name: 'extension_history');
    } finally {
      query.close();
    }
  }

  /// Keeps the [maxItems] most recently accessed links.
  static void _trim(WebFavoritesList list) {
    if (list.list.length <= maxItems) {
      return;
    }

    // Newest first: lastAccessCompare orders oldest (and undated) first.
    final items = list.list.toList()
      ..sort((a, b) => HistoryLink.lastAccessCompare(b, a));
    for (final item in items.sublist(maxItems)) {
      list.list.remove(item);
    }
  }

  Future<void> clear() async {
    await _store.runInTransactionAsync(TxMode.write, (store, _) {
      final list = _historyList(store);
      list.list.clear();
      store.box<WebFavoritesList>().put(list);
    }, null);
  }

  Future<void> record(HistoryLink link, {required bool preserveHistory}) async {
    if (link.series == null) {
      throw ArgumentError.value(
        link,
        'link',
        'History records require a series reference',
      );
    }

    if (preserveHistory) {
      await add(link);
      return;
    }

    await _store.runInTransactionAsync(TxMode.write, (store, _) {
      link.resolveDb(store: store);
      if (link.dbid > 0) {
        store.box<HistoryLink>().put(link);
      }
    }, null);
  }

  Future<void> add(HistoryLink link) async {
    link.requireSeries;
    await _store.runInTransactionAsync(TxMode.write, (store, _) {
      final list = _historyList(store);

      // Add/update link
      link.resolveDb(store: store);
      store.box<HistoryLink>().put(link);

      // Add to list
      if (list.list.contains(link)) {
        // noop if link already exists
        return;
      }

      list.list.add(link);
      _trim(list);
      store.box<WebFavoritesList>().put(list);
    }, null);
  }

  Future<void> remove(HistoryLink link) async {
    await _store.runInTransactionAsync(TxMode.write, (store, _) {
      final list = _historyList(store);
      link.resolveDb(store: store);

      if (list.list.contains(link)) {
        list.list.remove(link);
        store.box<WebFavoritesList>().put(list);
      }
    }, null);
  }
}

@Riverpod(keepAlive: true)
class WebReadMarkers extends _$WebReadMarkers {
  @override
  FutureOr<ReadMarkersDB> build() {
    final box = GagakuData().store.box<ReadMarkersDB>();
    final db = loadSingletonRow(box, ReadMarkersDB.new);

    // Adopts every stored row, including echoes of this notifier's own writes.
    // Comparing would mean encoding the whole marker map twice per event, and
    // read-marker selectors only rebuild when their result changes.
    watchSingletonRow(ref, box, (row) => state = AsyncData(row));

    return db;
  }

  Future<ReadMarkersDB> clear() async {
    ReadMarkersDB db = await future;
    db.markers.clear();

    final box = GagakuData().store.box<ReadMarkersDB>();
    db = db.copyWith();
    box.put(db);

    state = AsyncData(db);

    return db;
  }

  Future<ReadMarkersDB> set(String manga, String chapter, bool setRead) async {
    ReadMarkersDB db = await future;
    final keyExists = db.markers.containsKey(manga);

    // Refresh
    if (keyExists) {
      switch (setRead) {
        case true:
          db.markers[manga]?.add(chapter);
          break;
        case false:
          db.markers[manga]?.remove(chapter);
          break;
      }

      if (db.markers[manga]!.isEmpty) {
        db.markers.remove(manga);
      }
    } else {
      if (setRead) {
        db.markers[manga] = {chapter};
      }
    }

    final box = GagakuData().store.box<ReadMarkersDB>();
    db = db.copyWith();
    box.put(db);

    state = AsyncData(db);

    return db;
  }

  Future<ReadMarkersDB> setBulk(
    String manga, {
    Iterable<String>? read,
    Iterable<String>? unread,
  }) async {
    ReadMarkersDB db = await future;
    final keyExists = db.markers.containsKey(manga);

    // Refresh
    if (keyExists) {
      if (read != null) {
        db.markers[manga]?.addAll(read);
      }

      if (unread != null) {
        db.markers[manga]?.removeAll(unread);
      }

      if (db.markers[manga]!.isEmpty) {
        db.markers.remove(manga);
      }
    } else {
      if (read != null) {
        db.markers[manga] = {...read};
      }

      if (unread != null) {
        db.markers[manga] = {};
      }
    }

    final box = GagakuData().store.box<ReadMarkersDB>();
    db = db.copyWith();
    box.put(db);

    state = AsyncData(db);

    return db;
  }

  Future<ReadMarkersDB> deleteKey(String manga) async {
    ReadMarkersDB db = await future;
    final keyExists = db.markers.containsKey(manga);

    // Refresh
    if (keyExists) {
      db.markers.remove(manga);
    }

    final box = GagakuData().store.box<ReadMarkersDB>();
    db = db.copyWith();
    box.put(db);

    state = AsyncData(db);

    return db;
  }

  Future<ReadMarkersDB> migrate(String oldId, String newId) async {
    ReadMarkersDB db = await future;
    final keys = db.markers.keys.toList();
    bool updated = false;

    for (final key in keys) {
      if (key.startsWith('$oldId/')) {
        final newKey = key.replaceFirst('$oldId/', '$newId/');
        db.markers[newKey] = db.markers.remove(key)!;
        updated = true;
      }
    }

    if (updated) {
      final box = GagakuData().store.box<ReadMarkersDB>();
      db = db.copyWith();
      box.put(db);
      state = AsyncData(db);
    }
    return db;
  }

  Future<List<String>> getStaleKeys(Set<String> validKeys) async {
    final db = await future;
    return db.markers.keys.where((k) => !validKeys.contains(k)).toList();
  }

  Future<ReadMarkersDB> pruneKeys(List<String> staleKeys) async {
    ReadMarkersDB db = await future;
    bool updated = false;

    for (final key in staleKeys) {
      if (db.markers.containsKey(key)) {
        db.markers.remove(key);
        updated = true;
      }
    }

    if (updated) {
      final box = GagakuData().store.box<ReadMarkersDB>();
      db = db.copyWith();
      box.put(db);
      state = AsyncData(db);
    }
    return db;
  }
}

@riverpod
Stream<List<WebSourceInfo>> installedSources(Ref ref) async* {
  final box = GagakuData().store.box<WebSourceInfo>();
  final stream = box
      .query()
      .watch(triggerImmediately: true)
      .map((query) => query.find());

  await for (final items in stream) {
    yield items;
  }
}

@Riverpod(keepAlive: true, retry: noRetry)
class ExtensionSource extends _$ExtensionSource {
  ExtensionRuntime? _runtime;

  @override
  Future<WebSourceInfo> build(String sourceId) async {
    final repo = ExtensionRepository();
    final (source, body) = await repo.fetchSourceAndBody(sourceId);
    final initialBrowserState = ref
        .read(cloudflareBrowserStatesProvider.notifier)
        .take(sourceId);

    void onResetAllState(String id) {
      ref.read(extensionStateProvider.notifier).resetAllState(id);
    }

    void onSetExtensionState(String id, dynamic state) {
      ref.read(extensionStateProvider.notifier).setExtensionState(id, state);
    }

    void onSetExtensionSecureState(String id, dynamic state) {
      ref
          .read(extensionSecureStateProvider.notifier)
          .setExtensionState(id, state);
    }

    dynamic getExtensionState(String id) {
      return ref.read(extensionStateProvider.notifier).getExtensionState(id);
    }

    dynamic getExtensionSecureState(String id) {
      return ref
          .read(extensionSecureStateProvider.notifier)
          .getExtensionState(id);
    }

    final runtime = FjsExtensionRuntime(
      sourceId: sourceId,
      extensionHost: GagakuData().extensionHost,
      onResetAllState: onResetAllState,
      onSetExtensionState: onSetExtensionState,
      onSetExtensionSecureState: onSetExtensionSecureState,
      getExtensionState: getExtensionState,
      getExtensionSecureState: getExtensionSecureState,
      initialBrowserState: initialBrowserState,
    );
    _runtime = runtime;

    ref.onDispose(() {
      runtime.dispose();
      if (identical(_runtime, runtime)) {
        _runtime = null;
      }
    });

    try {
      await _extensionSourceInitPool.withResource(() async {
        if (identical(_runtime, runtime)) {
          await runtime.init(source, body);
        }
      });
    } catch (error, stackTrace) {
      if (initialBrowserState != null && isCloudflareBypassError(error)) {
        ref
            .read(cloudflareBrowserStatesProvider.notifier)
            .restoreIfAbsent(sourceId, initialBrowserState);
      }
      Error.throwWithStackTrace(error, stackTrace);
    }

    return source;
  }

  Future<dynamic> callBinding(
    String bindingId, [
    List<dynamic> args = const [],
  ]) async {
    await future;
    return await _runtime!.callBinding(bindingId, args);
  }

  Future<ExtensionForm> getSettingsForm() async {
    final source = await future;
    return await _runtime!.getSettingsForm(source);
  }

  Future<ExtensionForm> getForm(FormID id) async {
    final source = await future;
    return await _runtime!.getForm(source, id);
  }

  Future<void> uninitializeForms() async {
    final source = await future;
    await _runtime!.uninitializeForms(source);
  }

  Future<T> _retryRead<T>(
    String operation,
    Future<T> Function(ExtensionRuntime runtime) action,
  ) {
    final runtime = _runtime!;
    return retryCloudflareRead(
      () => action(runtime),
      onRetry: (attempt, delay) {
        final generation = runtime is FjsExtensionRuntime
            ? runtime.runtimeGeneration
            : null;
        logger.i(
          'ExtensionSource($sourceId) '
          'time=${cloudflareDiagnosticTimestamp()} '
          'Cloudflare read retry operation=$operation attempt=$attempt '
          'delayMs=${delay.inMilliseconds} '
          'runtimeGeneration=$generation',
        );
      },
      cookieStateRevision: () => runtime.cookieStateRevision,
      onCookieStateUnchanged: (attempt) {
        logger.i(
          'ExtensionSource($sourceId) '
          'time=${cloudflareDiagnosticTimestamp()} '
          'Cloudflare read not retried operation=$operation attempt=$attempt '
          'reason=cookieStateUnchanged',
        );
      },
    );
  }

  Future<List<DiscoverSection>> getDiscoverSections() async {
    final source = await future;
    return await _retryRead(
      'getDiscoverSections',
      (runtime) => runtime.getDiscoverSections(source),
    );
  }

  Future<PagedResults<DiscoverSectionItem>> getDiscoverSectionItems(
    DiscoverSection section,
    dynamic metadata,
  ) async {
    final source = await future;
    return await _retryRead(
      'getDiscoverSectionItems',
      (runtime) => runtime.getDiscoverSectionItems(source, section, metadata),
    );
  }

  Future<PagedResults<SearchResultItem>> searchManga(
    SearchQuery query,
    dynamic metadata, {
    SortingOption? sortOp,
  }) async {
    await future;
    return await _retryRead(
      'searchManga',
      (runtime) => runtime.searchManga(query, metadata, sortOp: sortOp),
    );
  }

  Future<WebManga?> getManga(String mangaId) async {
    await future;
    return await _retryRead('getManga', (runtime) => runtime.getManga(mangaId));
  }

  Future<SourceManga> getMangaDetails(String mangaId) async {
    await future;
    return await _retryRead(
      'getMangaDetails',
      (runtime) => runtime.getMangaDetails(mangaId),
    );
  }

  Future<MangaProgress?> getMangaProgress(SourceManga manga) async {
    final source = await future;
    return await _retryRead(
      'getMangaProgress',
      (runtime) => runtime.getMangaProgress(source, manga),
    );
  }

  Future<ExtensionForm> getMangaProgressManagementForm(
    SourceManga manga,
  ) async {
    final source = await future;
    return await _runtime!.getMangaProgressManagementForm(source, manga);
  }

  /// Not retried: a batch may have partially applied before failing.
  Future<ChapterReadActionQueueProcessingResult> processChapterReadActionQueue(
    List<TrackedMangaChapterReadAction> actions,
  ) async {
    final source = await future;
    return await _runtime!.processChapterReadActionQueue(source, actions);
  }

  Future<List<ManagedCollection>> getManagedCollections() async {
    final source = await future;
    return await _retryRead(
      'getManagedCollections',
      (runtime) => runtime.getManagedCollections(source),
    );
  }

  Future<List<ManagedCollectionItems>> getManagedCollectionItems(
    List<ManagedCollection> collections,
  ) async {
    final source = await future;
    return await _retryRead(
      'getManagedCollectionItems',
      (runtime) => runtime.getManagedCollectionItems(source, collections),
    );
  }

  /// Not retried: some changes may have applied before a failure.
  Future<List<ManagedCollectionChangeFailure>> applyManagedCollectionChanges(
    List<ManagedCollectionChange> changes,
  ) async {
    final source = await future;
    return await _runtime!.applyManagedCollectionChanges(source, changes);
  }

  Future<ChapterDetails> getChapterDetails(Chapter chapter) async {
    await future;
    return await _retryRead(
      'getChapterDetails',
      (runtime) => runtime.getChapterDetails(chapter),
    );
  }

  Future<String?> getMangaURL(String mangaId) async {
    await future;
    return await _retryRead(
      'getMangaURL',
      (runtime) => runtime.getMangaURL(mangaId),
    );
  }

  Future<List<SortingOption>?> getSortingOptions(SearchQuery query) async {
    await future;
    return await _retryRead(
      'getSortingOptions',
      (runtime) async => runtime.getSortingOptions(query),
    );
  }

  Future<ExtensionForm?> getAdvancedSearchForm(SearchQuery query) async {
    await future;
    return await _retryRead(
      'getAdvancedSearchForm',
      (runtime) => runtime.getAdvancedSearchForm(query),
    );
  }

  Future<bool> hasAdvancedSearchForm() async {
    await future;
    return _runtime!.hasAdvancedSearchForm;
  }

  Future<bool> hasSortOps() async {
    await future;
    return _runtime!.hasSortOps;
  }

  /// Returns the underlying [ExtensionRuntime] for this source.
  ///
  /// Ensures the provider is initialized before returning the runtime.
  Future<ExtensionRuntime> getRuntime() async {
    await future;
    return _runtime!;
  }
}

@Riverpod(retry: noRetry)
Future<WebSourceInfo> getExtensionFromId(Ref ref, String sourceId) async {
  try {
    return await ref.watch(extensionSourceProvider(sourceId).future);
  } catch (e) {
    throw UnknownSourceException(
      message: 'Invalid missing/source',
      sourceId: sourceId,
    );
  }
}
