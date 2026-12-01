import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meta/meta.dart';
import 'package:riverpod/experimental/mutation.dart';
import 'package:riverpod/misc.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:gagaku/log.dart';

mixin ListBasedInfiniteScrollMix<T>
    on AnyNotifier<AsyncValue<List<T>>, List<T>> {
  int offset = 0;
  bool hasNextPage = true;

  Future<List<T>> get future;

  @protected
  int get limit;

  @protected
  Future<List<T>> fetchData(int offset);

  Future<List<T>> getMore() async {
    final current = await future;

    if (!hasNextPage) {
      return [];
    }

    // If there is more content, get more
    if (current.length == offset + limit && hasNextPage) {
      final result = await fetchData(offset + limit);
      offset += limit;

      if (result.isEmpty) {
        hasNextPage = false;
      }

      state = AsyncData([...current, ...result]);

      return result;
    }

    // Otherwise, do nothing because there is no more content
    hasNextPage = false;

    return [];
  }
}

extension DisposeAfterExtension on Ref {
  /// Keeps an autoDispose provider alive for [duration] after its last
  /// listener goes away. Call it once per build.
  ///
  /// [debugLabel] names the provider in the log; `Ref` does not expose it.
  void disposeAfter(Duration duration, {String? debugLabel}) {
    final label = debugLabel ?? 'provider';
    Timer? timer;

    final link = keepAlive();

    onCancel(() {
      timer = Timer(duration, () {
        logger.d('$label: disposeAfter $duration');
        link.close();
      });
    });

    onResume(() {
      timer?.cancel();
    });

    onDispose(() {
      logger.d('$label: disposed');
      timer?.cancel();
    });
  }
}

extension WidgetRefWorkaround on WidgetRef {
  void invalidateifExists(
    ProviderBase<Object?> provider, {
    bool asReload = false,
  }) {
    if (read(provider.exists)) {
      invalidate(provider, asReload: asReload);
    }
  }

  // https://github.com/rrousselGit/riverpod/issues/3745
  Future<T> readAsync<T>(ProviderListenable<Future<T>> listenable) async {
    final sub = listenManual(listenable, (_, _) {});

    try {
      return await sub.read();
    } finally {
      sub.close();
    }
  }
}

extension RefWorkaround on Ref {
  void invalidateifExists(
    ProviderBase<Object?> provider, {
    bool asReload = false,
  }) {
    if (read(provider.exists)) {
      invalidate(provider, asReload: asReload);
    }
  }

  // https://github.com/rrousselGit/riverpod/issues/3745
  Future<T> readAsync<T>(ProviderListenable<Future<T>> listenable) async {
    final sub = listen(listenable, (_, _) {});

    try {
      return await sub.read();
    } finally {
      sub.close();
    }
  }
}

extension MutationTargetExtension on MutationTarget {
  Future<R> run<R>(Future<R> Function(MutationTransaction tsx) cb) {
    final mut = Mutation<R>();
    return mut.run(this, cb);
  }
}
