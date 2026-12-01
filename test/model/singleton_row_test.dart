import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/mangadex/model/config.dart';
import 'package:gagaku/model/config.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/reader/model/config.dart';
import 'package:gagaku/settings/convert.dart';
import 'package:gagaku/web/model/config.dart';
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

/// Lets any pending ObjectBox change notification arrive.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 200));

void main() {
  late Store store;
  late ProviderContainer container;

  setUpAll(() {
    store = Store(
      getObjectBoxModel(),
      directory: 'memory:gagaku_singleton_row_test',
    );
    GagakuData().store = store;
  });

  setUp(() {
    store.box<GagakuConfig>().removeAll();
    store.box<MangaDexConfig>().removeAll();
    store.box<ReaderConfig>().removeAll();
    store.box<ExtensionConfig>().removeAll();
    store.box<ReadMarkersDB>().removeAll();
    // Export expects the history list, which the app creates at startup.
    store.box<WebFavoritesList>()
      ..removeAll()
      ..put(WebFavoritesList(id: historyListUUID, name: 'History'));
    container = ProviderContainer.test();
  });

  tearDownAll(() {
    store.close();
  });

  /// Imports [edit]'s change to an export of the current data, the same way
  /// sync and backup restore do, without any provider refresh.
  Future<void> importEdited(void Function(Map<String, dynamic> data) edit) {
    final codec = GagakuDataCodec(store: store);
    return codec.export().then((data) {
      edit(data);
      return codec.import(data);
    });
  }

  test('an imported setting reaches listeners without invalidation', () async {
    final seen = <GagakuConfig>[];
    container.listen(gagakuSettingsProvider, (_, next) => seen.add(next));
    expect(container.read(gagakuSettingsProvider).updateChannel, 'stable');

    await importEdited((data) {
      (data[GagakuBackupBase.gagakuConfigKey] as Map)['updateChannel'] = 'beta';
    });

    await _eventually(() => seen.isNotEmpty);
    expect(container.read(gagakuSettingsProvider).updateChannel, 'beta');
  });

  test('saving does not notify a second time when the row echoes', () async {
    final seen = <GagakuConfig>[];
    container.listen(gagakuSettingsProvider, (_, next) => seen.add(next));

    final notifier = container.read(gagakuSettingsProvider.notifier);
    notifier.save(GagakuConfig(updateChannel: 'beta'));
    await _settle();

    expect(seen, hasLength(1));
    expect(seen.single.updateChannel, 'beta');
    expect(store.box<GagakuConfig>().count(), 1);
  });

  test('imported settings get the same back-fill as loaded ones', () async {
    final seen = <GagakuConfig>[];
    container.listen(gagakuSettingsProvider, (_, next) => seen.add(next));

    await importEdited((data) {
      final cfg = data[GagakuBackupBase.gagakuConfigKey] as Map;
      cfg['updateChannel'] = '';
      cfg['updateCheckCooldownHours'] = 0;
      cfg['checkForUpdates'] = false;
    });

    await _eventually(() => seen.isNotEmpty);
    final cfg = container.read(gagakuSettingsProvider);
    expect(cfg.checkForUpdates, isFalse);
    expect(cfg.updateChannel, 'stable');
    expect(cfg.updateCheckCooldownHours, 24);
    expect(store.box<GagakuConfig>().getAll().single.updateChannel, 'stable');
  });

  test('other configs adopt imported rows', () async {
    container.listen(mdConfigProvider, (_, _) {});
    container.listen(readerSettingsProvider, (_, _) {});
    container.listen(webConfigProvider, (_, _) {});
    final mdBefore = container.read(mdConfigProvider).dataSaver;
    final readerBefore = container.read(readerSettingsProvider).swipeGestures;

    await store.runInTransactionAsync(TxMode.write, (txStore, _) {
      final md = txStore.box<MangaDexConfig>().getAll().single;
      md.dataSaver = !md.dataSaver;
      txStore.box<MangaDexConfig>().put(md);

      final reader = txStore.box<ReaderConfig>().getAll().single;
      reader.swipeGestures = !reader.swipeGestures;
      txStore.box<ReaderConfig>().put(reader);

      final web = txStore.box<ExtensionConfig>().getAll().single;
      web.categoriesToUpdate = ['synthetic-category'];
      txStore.box<ExtensionConfig>().put(web);
    }, null);

    await _eventually(
      () => container.read(webConfigProvider).categoriesToUpdate.isNotEmpty,
    );
    expect(container.read(mdConfigProvider).dataSaver, !mdBefore);
    expect(container.read(readerSettingsProvider).swipeGestures, !readerBefore);
    expect(container.read(webConfigProvider).categoriesToUpdate, [
      'synthetic-category',
    ]);
  });

  test('read markers adopt an imported row', () async {
    container.listen(webReadMarkersProvider, (_, _) {});
    final before = await container.read(webReadMarkersProvider.future);
    expect(before.markers, isEmpty);

    await store.runInTransactionAsync(TxMode.write, (txStore, _) {
      final db = txStore.box<ReadMarkersDB>().getAll().single;
      db.markers = {
        'synthetic-source/synthetic-manga': {'synthetic-chapter'},
      };
      txStore.box<ReadMarkersDB>().put(db);
    }, null);

    await _eventually(
      () =>
          container.read(webReadMarkersProvider).value?.markers.isNotEmpty ??
          false,
    );
    expect(container.read(webReadMarkersProvider).value!.markers, {
      'synthetic-source/synthetic-manga': {'synthetic-chapter'},
    });
  });
}
