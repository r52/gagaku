part of 'model.dart';

@Riverpod(keepAlive: true)
class LoggedUser extends _$LoggedUser {
  @override
  Future<User?> build() async {
    final status = await ref.watch(authControlProvider.future);

    if (status != AuthenticationStatus.authenticated) {
      return null;
    }

    final api = ref.watch(mangadexProvider);
    final user = await api.getLoggedUser();

    return user;
  }
}

@Riverpod(keepAlive: true)
class AuthControl extends _$AuthControl {
  @override
  Stream<AuthenticationStatus> build() =>
      ref.watch(mangadexAuthProvider).status;

  Future<bool> login(
    String user,
    String pass,
    String clientId,
    String clientSecret,
  ) => ref
      .read(mangadexAuthProvider)
      .authenticate(user, pass, clientId, clientSecret);

  /// Logs out, then drops per-user data that would otherwise outlive the
  /// session.
  ///
  /// Status providers watch [loggedUserProvider] and clear themselves. The
  /// user-keyed lists and library are autoDispose, and the UI moves to the
  /// `null` user's entries. The cached library and follows feed are dropped
  /// from the response cache. [ReadChapters] is keepAlive; it rebuilds
  /// empty, without a request.
  Future<void> logout() async {
    await ref.read(mangadexAuthProvider).logout();

    final api = ref.read(mangadexProvider);
    await api.invalidateAll(MangaDexFeeds.library.key);
    await api.invalidateAll(MangaDexFeeds.latestChapters.key);
    ref.invalidate(readChaptersProvider);
  }
}

final authControlLoginMutation = Mutation<bool>();
