part of 'model.dart';

@riverpod
class UserLibrary extends _$UserLibrary {
  @override
  Future<Map<String, MangaReadingStatus>> build(String? userId) async {
    if (userId == null) {
      return {};
    }

    final api = ref.watch(mangadexProvider);
    final library = await api.fetchUserLibrary(userId);

    ref.disposeAfter(const Duration(minutes: 5), debugLabel: '$runtimeType');

    return library;
  }

  Future<Map<String, MangaReadingStatus>> set(
    Manga manga,
    MangaReadingStatus? status,
  ) async {
    final oldstate = await future;
    final newState = Map.of(oldstate);

    if (status == null) {
      newState.remove(manga.id);
    } else {
      newState[manga.id] = status;
    }

    state = AsyncData(newState);

    return newState;
  }

  /// Clears the list and refetch from the beginning
  Future<void> clear() async {
    final api = ref.read(mangadexProvider);
    await api.invalidateAll('UserLibrary');

    ref.invalidateSelf();
  }
}

@riverpod
class ReadingStatus extends _$ReadingStatus {
  @override
  Future<MangaReadingStatus?> build(Manga manga) async {
    final me = await ref.watch(loggedUserProvider.future);

    if (me == null) {
      return null;
    }

    final api = ref.watch(mangadexProvider);
    final status = await api.getMangaReadingStatus(manga);

    ref.disposeAfter(const Duration(minutes: 5), debugLabel: '$runtimeType');

    return status;
  }

  Future<bool> set(MangaReadingStatus? status) async {
    final me = await ref.readAsync(loggedUserProvider.future);

    if (me == null) {
      throw StateError('User not logged in');
    }

    final api = ref.read(mangadexProvider);

    MangaReadingStatus? resolved = status == MangaReadingStatus.remove
        ? null
        : status;
    bool success = await api.setMangaReadingStatus(manga, resolved);
    if (success) {
      if (ref.read(userLibraryProvider(me.id).exists)) {
        ref.run((tsx) async {
          return await tsx
              .get(userLibraryProvider(me.id).notifier)
              .set(manga, resolved);
        });
      }

      state = AsyncData(resolved);
    }

    return success;
  }
}

final readingStatusMutation = Mutation<bool>();

@riverpod
class FollowingStatus extends _$FollowingStatus {
  @override
  Future<bool> build(Manga manga) async {
    final me = await ref.watch(loggedUserProvider.future);

    if (me == null) {
      return false;
    }

    final api = ref.watch(mangadexProvider);
    final status = await api.getMangaFollowing(manga);

    ref.disposeAfter(const Duration(minutes: 5), debugLabel: '$runtimeType');

    return status;
  }

  Future<bool> set(bool following) async {
    final me = await ref.readAsync(loggedUserProvider.future);

    if (me == null) {
      throw StateError('User not logged in');
    }

    final api = ref.read(mangadexProvider);

    bool success = await api.setMangaFollowing(manga, following);
    if (success) {
      state = AsyncData(following);
    }

    return success;
  }
}

final followStatusMutation = Mutation<bool>();
