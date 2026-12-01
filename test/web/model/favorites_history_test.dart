import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/web/model/model.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:riverpod/riverpod.dart';

/// Waits for ObjectBox change notifications, which arrive asynchronously.
Future<void> _eventually(bool Function() condition) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Condition not met before the deadline');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

HistoryLink _link(String id, {DateTime? lastAccessed}) =>
    HistoryLink.fromSeries(
      title: 'Synthetic $id',
      series: WebSeriesRef.extension(sourceId: 'synthetic-source', mangaId: id),
      lastAccessed: lastAccessed,
    );

/// Writes a favorites list holding [link] from another isolate, as a sync
/// import does. Top-level so the callback captures nothing unsendable.
Future<void> _importList(Store store, HistoryLink link) =>
    store.runInTransactionAsync(TxMode.write, (txStore, HistoryLink link) {
      final list = WebFavoritesList(id: 'imported', name: 'Imported');
      txStore.box<HistoryLink>().put(link);
      list.list.add(link);
      txStore.box<WebFavoritesList>().put(list);
    }, link);

void main() {
  late Store store;

  setUpAll(() {
    store = Store(
      getObjectBoxModel(),
      directory: 'memory:gagaku_favorites_history_test',
    );
    GagakuData().store = store;
  });

  setUp(() {
    store.box<WebFavoritesList>().removeAll();
    store.box<HistoryLink>().removeAll();
  });

  tearDownAll(() {
    store.close();
  });

  WebFavoritesList? historyList() {
    final query = store
        .box<WebFavoritesList>()
        .query(WebFavoritesList_.id.equals(historyListUUID))
        .build();
    try {
      return query.findUnique();
    } finally {
      query.close();
    }
  }

  group('WebFavorites', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer.test();
    });

    test('loads lists in order, without the history list', () {
      store.box<WebFavoritesList>().putMany([
        WebFavoritesList(id: historyListUUID, name: 'extension_history'),
        WebFavoritesList(id: 'second', name: 'Second', sortOrder: 1),
        WebFavoritesList(id: 'first', name: 'First', sortOrder: 0),
      ]);

      final lists = container.read(webFavoritesProvider).lists;
      expect(lists.map((list) => list.id), ['first', 'second']);
    });

    test('picks up writes made outside the notifier', () async {
      container.listen(webFavoritesProvider, (_, _) {});
      expect(container.read(webFavoritesProvider).lists, isEmpty);

      final link = _link('external');
      await _importList(store, link);

      await _eventually(
        () => container.read(webFavoritesProvider).listIdsOf(link).isNotEmpty,
      );
      expect(
        container.read(webFavoritesProvider).lists.single.name,
        'Imported',
      );
    });

    test('add, remove, and removeFromAll update list membership', () async {
      container.listen(webFavoritesProvider, (_, _) {});
      final notifier = container.read(webFavoritesProvider.notifier);
      final link = _link('member');
      Set<int> ids() => container.read(webFavoritesProvider).listIdsOf(link);

      await notifier.add(WebFavoritesList(id: 'a', name: 'A'), link);
      await _eventually(() => ids().length == 1);

      final listB = WebFavoritesList(id: 'b', name: 'B', sortOrder: 1);
      await notifier.add(listB, link);
      await _eventually(() => ids().length == 2);

      final storedB = container
          .read(webFavoritesProvider)
          .lists
          .singleWhere((list) => list.id == 'b');
      await notifier.remove(storedB, link);
      await _eventually(() => ids().length == 1);

      await notifier.removeFromAll(link);
      await _eventually(() => ids().isEmpty);
      expect(container.read(webFavoritesProvider).lists, hasLength(2));
    });
  });

  group('WebHistoryRepository', () {
    test('the first add creates the history list', () async {
      expect(historyList(), isNull);

      await WebHistoryRepository(store).add(_link('first'));

      expect(historyList()!.list.map((link) => link.title), [
        'Synthetic first',
      ]);
    });

    test('removing from a missing history list creates nothing', () async {
      await WebHistoryRepository(store).remove(_link('absent'));

      expect(historyList(), isNull);
    });

    test('keeps the most recently accessed links', () async {
      final start = DateTime.utc(2026, 1, 1);
      final history = WebHistoryRepository(store);

      // A full history list, oldest entry first.
      final full = WebFavoritesList(
        id: historyListUUID,
        name: 'extension_history',
      );
      final oldLinks = [
        for (var i = 0; i < WebHistoryRepository.maxItems; i++)
          _link('old-$i', lastAccessed: start.add(Duration(minutes: i))),
      ];
      store.box<HistoryLink>().putMany(oldLinks);
      full.list.addAll(oldLinks);
      store.box<WebFavoritesList>().put(full);
      final newest = _link(
        'newest',
        lastAccessed: start.add(const Duration(days: 30)),
      );
      await history.add(newest);

      final titles = historyList()!.list.map((link) => link.title).toSet();
      expect(titles, hasLength(WebHistoryRepository.maxItems));
      expect(titles, contains('Synthetic newest'));
      expect(titles, isNot(contains('Synthetic old-0')));
    });

    test('clear empties the history list', () async {
      final history = WebHistoryRepository(store);
      await history.add(_link('cleared'));

      await history.clear();

      expect(historyList()!.list, isEmpty);
    });
  });
}
