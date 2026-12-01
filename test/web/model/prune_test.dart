import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/web/model/config.dart';
import 'package:gagaku/web/model/model.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  group('Extension Pruning Tests', () {
    late Store store;
    late ProviderContainer container;

    setUpAll(() {
      store = Store(
        getObjectBoxModel(),
        directory: 'memory:gagaku_prune_test_db',
      );
      GagakuData().store = store;
    });

    setUp(() {
      store.box<ExtensionStateDB>().removeAll();
      store.box<ReadMarkersDB>().removeAll();
      store.box<HistoryLink>().removeAll();
      store.box<WebFavoritesList>().removeAll();
      store.box<WebSourceInfo>().removeAll();

      container = ProviderContainer();
    });

    tearDownAll(() {
      store.close();
    });

    test('ExtensionState pruning logic filters properly', () {
      final repo = ExtensionStateRepository(store);

      repo.set('installed_ext', {'val': 1});
      repo.set('uninstalled_ext', {'val': 2});

      // Simulate checking installed extensions
      final installedIds = {'installed_ext'};
      final staleKeys = repo.staleSourceIds(installedIds);

      expect(staleKeys, contains('uninstalled_ext'));
      expect(staleKeys.contains('installed_ext'), isFalse);

      // Prune
      repo.prune(staleKeys);

      expect(repo.get('installed_ext'), {'val': 1});
      expect(repo.get('uninstalled_ext'), isNull);

      // Check Objectbox directly
      final query = store
          .box<ExtensionStateDB>()
          .query(ExtensionStateDB_.secure.equals(false))
          .build();
      final db = query.findUnique();
      query.close();
      expect(db?.state.containsKey('uninstalled_ext'), isFalse);
    });

    test('Test ExtensionSecureState pruning clears orphaned secure tokens', () {
      final repo = ExtensionStateRepository(store);

      repo.set('ext1', {'tok': 'secureA'}, secure: true);
      repo.set('ext2', {'tok': 'secureB'}, secure: true);

      // Assume only ext2 is still installed
      final staleKeys = repo.staleSourceIds({'ext2'}, secure: true);
      expect(staleKeys.single, 'ext1');

      repo.prune(staleKeys, secure: true);
      expect(repo.get('ext1', secure: true), isNull);
      expect(repo.get('ext2', secure: true), {'tok': 'secureB'});
    });

    test(
      'WebReadMarkers pruning validates against HistoryStore keys properly',
      () async {
        final notifier = container.read(webReadMarkersProvider.notifier);

        await notifier.set('ext/manga_1', 'ch1', true);
        await notifier.set('ext/manga_2', 'ch2', true);

        await notifier.future; // wait for completion

        final validUrls = {'ext/manga_1'};

        final staleKeys = await notifier.getStaleKeys(validUrls);
        expect(staleKeys, contains('ext/manga_2'));
        expect(staleKeys.contains('ext/manga_1'), isFalse);

        await notifier.pruneKeys(staleKeys);

        final db = await notifier.future;
        expect(db.markers.containsKey('ext/manga_2'), isFalse);
        expect(db.markers.containsKey('ext/manga_1'), isTrue);
      },
    );
  });
}
