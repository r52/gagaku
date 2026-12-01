import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/web/model/config.dart';
import 'package:gagaku/web/model/model.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:riverpod/riverpod.dart';

void main() {
  late Store store;

  setUpAll(() {
    store = Store(
      getObjectBoxModel(),
      directory: 'memory:gagaku_extension_state_test',
    );
    GagakuData().store = store;
  });

  setUp(() {
    store.box<ExtensionStateDB>().removeAll();
    store.box<ReadMarkersDB>().removeAll();
  });

  tearDownAll(() {
    store.close();
  });

  group('ExtensionStateRepository', () {
    test('reset clears only plain state', () {
      final repo = ExtensionStateRepository(store)
        ..set('ext', {'setting': 1})
        ..set('ext', {'token': 'synthetic'}, secure: true);

      repo.reset('ext');

      expect(repo.get('ext'), isNull);
      expect(repo.get('ext', secure: true), {'token': 'synthetic'});
    });

    test('clearAll clears both kinds of state', () {
      final repo = ExtensionStateRepository(store)
        ..set('ext', {'setting': 1})
        ..set('ext', {'token': 'synthetic'}, secure: true);

      repo.clearAll();

      expect(repo.get('ext'), isNull);
      expect(repo.get('ext', secure: true), isNull);
      expect(store.box<ExtensionStateDB>().count(), 2);
    });

    test('reads see rows written outside the repository', () {
      final repo = ExtensionStateRepository(store);
      expect(repo.get('ext'), isNull);

      store.box<ExtensionStateDB>().put(
        ExtensionStateDB(
          state: {
            'ext': {'imported': true},
          },
        ),
      );

      expect(repo.get('ext'), {'imported': true});
    });

    test('reads create no rows', () {
      final repo = ExtensionStateRepository(store);

      repo.get('ext');
      repo.staleSourceIds({}, secure: true);

      expect(store.box<ExtensionStateDB>().count(), 0);
    });
  });

  group('WebReadMarkers', () {
    test('updates leave the previous state untouched', () async {
      final container = ProviderContainer.test();
      final notifier = container.read(webReadMarkersProvider.notifier);
      await notifier.set('ext/manga', 'chapter-1', true);
      final before = await notifier.future;

      await notifier.set('ext/manga', 'chapter-2', true);

      expect(before.markers['ext/manga'], {'chapter-1'});
      expect((await notifier.future).markers['ext/manga'], {
        'chapter-1',
        'chapter-2',
      });
    });
  });
}
