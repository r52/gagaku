// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LoggedUser)
final loggedUserProvider = LoggedUserProvider._();

final class LoggedUserProvider
    extends $AsyncNotifierProvider<LoggedUser, User?> {
  LoggedUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loggedUserProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loggedUserHash();

  @$internal
  @override
  LoggedUser create() => LoggedUser();
}

String _$loggedUserHash() => r'8ab1dc95c56b57c32b0b37a2beafb587da10c795';

abstract class _$LoggedUser extends $AsyncNotifier<User?> {
  FutureOr<User?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<User?>, User?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<User?>, User?>,
              AsyncValue<User?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(AuthControl)
final authControlProvider = AuthControlProvider._();

final class AuthControlProvider
    extends $StreamNotifierProvider<AuthControl, AuthenticationStatus> {
  AuthControlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControlProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControlHash();

  @$internal
  @override
  AuthControl create() => AuthControl();
}

String _$authControlHash() => r'7d639a4e54413b3d0555c04fba31a1d830e0e752';

abstract class _$AuthControl extends $StreamNotifier<AuthenticationStatus> {
  Stream<AuthenticationStatus> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<AuthenticationStatus>, AuthenticationStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<AuthenticationStatus>,
                AuthenticationStatus
              >,
              AsyncValue<AuthenticationStatus>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(MangaChaptersListSort)
final mangaChaptersListSortProvider = MangaChaptersListSortProvider._();

final class MangaChaptersListSortProvider
    extends $NotifierProvider<MangaChaptersListSort, ListSort> {
  MangaChaptersListSortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mangaChaptersListSortProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mangaChaptersListSortHash();

  @$internal
  @override
  MangaChaptersListSort create() => MangaChaptersListSort();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListSort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListSort>(value),
    );
  }
}

String _$mangaChaptersListSortHash() =>
    r'71b85b6dcf773f1b96a7175794184871a99dc3dc';

abstract class _$MangaChaptersListSort extends $Notifier<ListSort> {
  ListSort build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ListSort, ListSort>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ListSort, ListSort>,
              ListSort,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ReadChapters)
final readChaptersProvider = ReadChaptersFamily._();

final class ReadChaptersProvider
    extends $AsyncNotifierProvider<ReadChapters, ReadChaptersMap> {
  ReadChaptersProvider._({
    required ReadChaptersFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'readChaptersProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$readChaptersHash();

  @override
  String toString() {
    return r'readChaptersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReadChapters create() => ReadChapters();

  @override
  bool operator ==(Object other) {
    return other is ReadChaptersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$readChaptersHash() => r'832d851108491552afa256cb774e69941c69e094';

final class ReadChaptersFamily extends $Family
    with
        $ClassFamilyOverride<
          ReadChapters,
          AsyncValue<ReadChaptersMap>,
          ReadChaptersMap,
          FutureOr<ReadChaptersMap>,
          String?
        > {
  ReadChaptersFamily._()
    : super(
        retry: null,
        name: r'readChaptersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  ReadChaptersProvider call(String? userId) =>
      ReadChaptersProvider._(argument: userId, from: this);

  @override
  String toString() => r'readChaptersProvider';
}

abstract class _$ReadChapters extends $AsyncNotifier<ReadChaptersMap> {
  late final _$args = ref.$arg as String?;
  String? get userId => _$args;

  FutureOr<ReadChaptersMap> build(String? userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ReadChaptersMap>, ReadChaptersMap>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ReadChaptersMap>, ReadChaptersMap>,
              AsyncValue<ReadChaptersMap>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(mangaReadChapters)
final mangaReadChaptersProvider = MangaReadChaptersFamily._();

final class MangaReadChaptersProvider
    extends
        $FunctionalProvider<
          AsyncValue<ReadChapterSet?>,
          ReadChapterSet?,
          FutureOr<ReadChapterSet?>
        >
    with $FutureModifier<ReadChapterSet?>, $FutureProvider<ReadChapterSet?> {
  MangaReadChaptersProvider._({
    required MangaReadChaptersFamily super.from,
    required Manga super.argument,
  }) : super(
         retry: null,
         name: r'mangaReadChaptersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mangaReadChaptersHash();

  @override
  String toString() {
    return r'mangaReadChaptersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ReadChapterSet?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ReadChapterSet?> create(Ref ref) {
    final argument = this.argument as Manga;
    return mangaReadChapters(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MangaReadChaptersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mangaReadChaptersHash() => r'f69cb236a372dfc346cf9c9ba750a26961c8069d';

final class MangaReadChaptersFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ReadChapterSet?>, Manga> {
  MangaReadChaptersFamily._()
    : super(
        retry: null,
        name: r'mangaReadChaptersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MangaReadChaptersProvider call(Manga manga) =>
      MangaReadChaptersProvider._(argument: manga, from: this);

  @override
  String toString() => r'mangaReadChaptersProvider';
}

@ProviderFor(customListCommands)
final customListCommandsProvider = CustomListCommandsFamily._();

final class CustomListCommandsProvider
    extends
        $FunctionalProvider<
          CustomListCommands,
          CustomListCommands,
          CustomListCommands
        >
    with $Provider<CustomListCommands> {
  CustomListCommandsProvider._({
    required CustomListCommandsFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'customListCommandsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customListCommandsHash();

  @override
  String toString() {
    return r'customListCommandsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<CustomListCommands> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CustomListCommands create(Ref ref) {
    final argument = this.argument as String?;
    return customListCommands(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomListCommands value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomListCommands>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CustomListCommandsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customListCommandsHash() =>
    r'4a068a47bb1f8df466a806899dcad57ab2c4d4f6';

final class CustomListCommandsFamily extends $Family
    with $FunctionalFamilyOverride<CustomListCommands, String?> {
  CustomListCommandsFamily._()
    : super(
        retry: null,
        name: r'customListCommandsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CustomListCommandsProvider call(String? userId) =>
      CustomListCommandsProvider._(argument: userId, from: this);

  @override
  String toString() => r'customListCommandsProvider';
}

@ProviderFor(UserLists)
final userListsProvider = UserListsFamily._();

final class UserListsProvider
    extends $AsyncNotifierProvider<UserLists, List<CustomList>> {
  UserListsProvider._({
    required UserListsFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'userListsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userListsHash();

  @override
  String toString() {
    return r'userListsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserLists create() => UserLists();

  @override
  bool operator ==(Object other) {
    return other is UserListsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userListsHash() => r'0492ae834eee092d46c12ce9ff5a94a6d26547a4';

final class UserListsFamily extends $Family
    with
        $ClassFamilyOverride<
          UserLists,
          AsyncValue<List<CustomList>>,
          List<CustomList>,
          FutureOr<List<CustomList>>,
          String?
        > {
  UserListsFamily._()
    : super(
        retry: null,
        name: r'userListsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserListsProvider call(String? userId) =>
      UserListsProvider._(argument: userId, from: this);

  @override
  String toString() => r'userListsProvider';
}

abstract class _$UserLists extends $AsyncNotifier<List<CustomList>> {
  late final _$args = ref.$arg as String?;
  String? get userId => _$args;

  FutureOr<List<CustomList>> build(String? userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<CustomList>>, List<CustomList>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<CustomList>>, List<CustomList>>,
              AsyncValue<List<CustomList>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(FollowedLists)
final followedListsProvider = FollowedListsFamily._();

final class FollowedListsProvider
    extends $AsyncNotifierProvider<FollowedLists, List<CustomList>> {
  FollowedListsProvider._({
    required FollowedListsFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'followedListsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$followedListsHash();

  @override
  String toString() {
    return r'followedListsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FollowedLists create() => FollowedLists();

  @override
  bool operator ==(Object other) {
    return other is FollowedListsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$followedListsHash() => r'eac213d573718e594eb73e1af71b50028af0c0ab';

final class FollowedListsFamily extends $Family
    with
        $ClassFamilyOverride<
          FollowedLists,
          AsyncValue<List<CustomList>>,
          List<CustomList>,
          FutureOr<List<CustomList>>,
          String?
        > {
  FollowedListsFamily._()
    : super(
        retry: null,
        name: r'followedListsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FollowedListsProvider call(String? userId) =>
      FollowedListsProvider._(argument: userId, from: this);

  @override
  String toString() => r'followedListsProvider';
}

abstract class _$FollowedLists extends $AsyncNotifier<List<CustomList>> {
  late final _$args = ref.$arg as String?;
  String? get userId => _$args;

  FutureOr<List<CustomList>> build(String? userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<CustomList>>, List<CustomList>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<CustomList>>, List<CustomList>>,
              AsyncValue<List<CustomList>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(ListSource)
final listSourceProvider = ListSourceFamily._();

final class ListSourceProvider
    extends $AsyncNotifierProvider<ListSource, CustomList?> {
  ListSourceProvider._({
    required ListSourceFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'listSourceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listSourceHash();

  @override
  String toString() {
    return r'listSourceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ListSource create() => ListSource();

  @override
  bool operator ==(Object other) {
    return other is ListSourceProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listSourceHash() => r'0cf67741a00f21b6b365521a7a79292c99dcd227';

final class ListSourceFamily extends $Family
    with
        $ClassFamilyOverride<
          ListSource,
          AsyncValue<CustomList?>,
          CustomList?,
          FutureOr<CustomList?>,
          String
        > {
  ListSourceFamily._()
    : super(
        retry: noRetry,
        name: r'listSourceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ListSourceProvider call(String listId) =>
      ListSourceProvider._(argument: listId, from: this);

  @override
  String toString() => r'listSourceProvider';
}

abstract class _$ListSource extends $AsyncNotifier<CustomList?> {
  late final _$args = ref.$arg as String;
  String get listId => _$args;

  FutureOr<CustomList?> build(String listId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CustomList?>, CustomList?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomList?>, CustomList?>,
              AsyncValue<CustomList?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(MangaDexHistory)
final mangaDexHistoryProvider = MangaDexHistoryProvider._();

final class MangaDexHistoryProvider
    extends $AsyncNotifierProvider<MangaDexHistory, Queue<Chapter>> {
  MangaDexHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mangaDexHistoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mangaDexHistoryHash();

  @$internal
  @override
  MangaDexHistory create() => MangaDexHistory();
}

String _$mangaDexHistoryHash() => r'6aba5f8b7bfb820b8fefc76131f990bc8298c00b';

abstract class _$MangaDexHistory extends $AsyncNotifier<Queue<Chapter>> {
  FutureOr<Queue<Chapter>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Queue<Chapter>>, Queue<Chapter>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Queue<Chapter>>, Queue<Chapter>>,
              AsyncValue<Queue<Chapter>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(UserLibrary)
final userLibraryProvider = UserLibraryFamily._();

final class UserLibraryProvider
    extends
        $AsyncNotifierProvider<UserLibrary, Map<String, MangaReadingStatus>> {
  UserLibraryProvider._({
    required UserLibraryFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'userLibraryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userLibraryHash();

  @override
  String toString() {
    return r'userLibraryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserLibrary create() => UserLibrary();

  @override
  bool operator ==(Object other) {
    return other is UserLibraryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userLibraryHash() => r'3d75d2b235fbd03df8f687600930eedfa3f317b5';

final class UserLibraryFamily extends $Family
    with
        $ClassFamilyOverride<
          UserLibrary,
          AsyncValue<Map<String, MangaReadingStatus>>,
          Map<String, MangaReadingStatus>,
          FutureOr<Map<String, MangaReadingStatus>>,
          String?
        > {
  UserLibraryFamily._()
    : super(
        retry: null,
        name: r'userLibraryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserLibraryProvider call(String? userId) =>
      UserLibraryProvider._(argument: userId, from: this);

  @override
  String toString() => r'userLibraryProvider';
}

abstract class _$UserLibrary
    extends $AsyncNotifier<Map<String, MangaReadingStatus>> {
  late final _$args = ref.$arg as String?;
  String? get userId => _$args;

  FutureOr<Map<String, MangaReadingStatus>> build(String? userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Map<String, MangaReadingStatus>>,
              Map<String, MangaReadingStatus>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, MangaReadingStatus>>,
                Map<String, MangaReadingStatus>
              >,
              AsyncValue<Map<String, MangaReadingStatus>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(ReadingStatus)
final readingStatusProvider = ReadingStatusFamily._();

final class ReadingStatusProvider
    extends $AsyncNotifierProvider<ReadingStatus, MangaReadingStatus?> {
  ReadingStatusProvider._({
    required ReadingStatusFamily super.from,
    required Manga super.argument,
  }) : super(
         retry: null,
         name: r'readingStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$readingStatusHash();

  @override
  String toString() {
    return r'readingStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReadingStatus create() => ReadingStatus();

  @override
  bool operator ==(Object other) {
    return other is ReadingStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$readingStatusHash() => r'f5d934a0db759dfb0aeb17844823452843c1fddd';

final class ReadingStatusFamily extends $Family
    with
        $ClassFamilyOverride<
          ReadingStatus,
          AsyncValue<MangaReadingStatus?>,
          MangaReadingStatus?,
          FutureOr<MangaReadingStatus?>,
          Manga
        > {
  ReadingStatusFamily._()
    : super(
        retry: null,
        name: r'readingStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ReadingStatusProvider call(Manga manga) =>
      ReadingStatusProvider._(argument: manga, from: this);

  @override
  String toString() => r'readingStatusProvider';
}

abstract class _$ReadingStatus extends $AsyncNotifier<MangaReadingStatus?> {
  late final _$args = ref.$arg as Manga;
  Manga get manga => _$args;

  FutureOr<MangaReadingStatus?> build(Manga manga);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<MangaReadingStatus?>, MangaReadingStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MangaReadingStatus?>, MangaReadingStatus?>,
              AsyncValue<MangaReadingStatus?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(FollowingStatus)
final followingStatusProvider = FollowingStatusFamily._();

final class FollowingStatusProvider
    extends $AsyncNotifierProvider<FollowingStatus, bool> {
  FollowingStatusProvider._({
    required FollowingStatusFamily super.from,
    required Manga super.argument,
  }) : super(
         retry: null,
         name: r'followingStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$followingStatusHash();

  @override
  String toString() {
    return r'followingStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FollowingStatus create() => FollowingStatus();

  @override
  bool operator ==(Object other) {
    return other is FollowingStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$followingStatusHash() => r'c87cd6183f3659234f0bc67386f34d28e9b5a401';

final class FollowingStatusFamily extends $Family
    with
        $ClassFamilyOverride<
          FollowingStatus,
          AsyncValue<bool>,
          bool,
          FutureOr<bool>,
          Manga
        > {
  FollowingStatusFamily._()
    : super(
        retry: null,
        name: r'followingStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FollowingStatusProvider call(Manga manga) =>
      FollowingStatusProvider._(argument: manga, from: this);

  @override
  String toString() => r'followingStatusProvider';
}

abstract class _$FollowingStatus extends $AsyncNotifier<bool> {
  late final _$args = ref.$arg as Manga;
  Manga get manga => _$args;

  FutureOr<bool> build(Manga manga);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(TagList)
final tagListProvider = TagListProvider._();

final class TagListProvider
    extends $AsyncNotifierProvider<TagList, Iterable<Tag>> {
  TagListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tagListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tagListHash();

  @$internal
  @override
  TagList create() => TagList();
}

String _$tagListHash() => r'0196fc7cdaa7989fc6255d343c1c3b2e19c37d1f';

abstract class _$TagList extends $AsyncNotifier<Iterable<Tag>> {
  FutureOr<Iterable<Tag>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Iterable<Tag>>, Iterable<Tag>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Iterable<Tag>>, Iterable<Tag>>,
              AsyncValue<Iterable<Tag>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(Statistics)
final statisticsProvider = StatisticsProvider._();

final class StatisticsProvider
    extends $AsyncNotifierProvider<Statistics, Map<String, MangaStatistics>> {
  StatisticsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statisticsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statisticsHash();

  @$internal
  @override
  Statistics create() => Statistics();
}

String _$statisticsHash() => r'70b5cf688f9e273a71a6b0f22f75b6cecb3ee06b';

abstract class _$Statistics
    extends $AsyncNotifier<Map<String, MangaStatistics>> {
  FutureOr<Map<String, MangaStatistics>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Map<String, MangaStatistics>>,
              Map<String, MangaStatistics>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, MangaStatistics>>,
                Map<String, MangaStatistics>
              >,
              AsyncValue<Map<String, MangaStatistics>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(mangaStatistics)
final mangaStatisticsProvider = MangaStatisticsFamily._();

final class MangaStatisticsProvider
    extends
        $FunctionalProvider<
          AsyncValue<MangaStatistics>,
          MangaStatistics,
          FutureOr<MangaStatistics>
        >
    with $FutureModifier<MangaStatistics>, $FutureProvider<MangaStatistics> {
  MangaStatisticsProvider._({
    required MangaStatisticsFamily super.from,
    required Manga super.argument,
  }) : super(
         retry: null,
         name: r'mangaStatisticsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mangaStatisticsHash();

  @override
  String toString() {
    return r'mangaStatisticsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MangaStatistics> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MangaStatistics> create(Ref ref) {
    final argument = this.argument as Manga;
    return mangaStatistics(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MangaStatisticsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mangaStatisticsHash() => r'85f095879af719ed506a0b58e3895197db304241';

final class MangaStatisticsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MangaStatistics>, Manga> {
  MangaStatisticsFamily._()
    : super(
        retry: null,
        name: r'mangaStatisticsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MangaStatisticsProvider call(Manga manga) =>
      MangaStatisticsProvider._(argument: manga, from: this);

  @override
  String toString() => r'mangaStatisticsProvider';
}

@ProviderFor(ChapterStats)
final chapterStatsProvider = ChapterStatsProvider._();

final class ChapterStatsProvider
    extends
        $AsyncNotifierProvider<ChapterStats, Map<String, ChapterStatistics>> {
  ChapterStatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chapterStatsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chapterStatsHash();

  @$internal
  @override
  ChapterStats create() => ChapterStats();
}

String _$chapterStatsHash() => r'1da50878a2ed9714ecf91f517d85e3ff125be2db';

abstract class _$ChapterStats
    extends $AsyncNotifier<Map<String, ChapterStatistics>> {
  FutureOr<Map<String, ChapterStatistics>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Map<String, ChapterStatistics>>,
              Map<String, ChapterStatistics>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, ChapterStatistics>>,
                Map<String, ChapterStatistics>
              >,
              AsyncValue<Map<String, ChapterStatistics>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(Ratings)
final ratingsProvider = RatingsFamily._();

final class RatingsProvider
    extends $AsyncNotifierProvider<Ratings, SelfRating?> {
  RatingsProvider._({
    required RatingsFamily super.from,
    required Manga super.argument,
  }) : super(
         retry: null,
         name: r'ratingsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ratingsHash();

  @override
  String toString() {
    return r'ratingsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Ratings create() => Ratings();

  @override
  bool operator ==(Object other) {
    return other is RatingsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ratingsHash() => r'91335c72667cff6fe4404473e4c13805ca2d796b';

final class RatingsFamily extends $Family
    with
        $ClassFamilyOverride<
          Ratings,
          AsyncValue<SelfRating?>,
          SelfRating?,
          FutureOr<SelfRating?>,
          Manga
        > {
  RatingsFamily._()
    : super(
        retry: null,
        name: r'ratingsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RatingsProvider call(Manga manga) =>
      RatingsProvider._(argument: manga, from: this);

  @override
  String toString() => r'ratingsProvider';
}

abstract class _$Ratings extends $AsyncNotifier<SelfRating?> {
  late final _$args = ref.$arg as Manga;
  Manga get manga => _$args;

  FutureOr<SelfRating?> build(Manga manga);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SelfRating?>, SelfRating?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SelfRating?>, SelfRating?>,
              AsyncValue<SelfRating?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(mangadex)
final mangadexProvider = MangadexProvider._();

final class MangadexProvider
    extends $FunctionalProvider<MangaDexModel, MangaDexModel, MangaDexModel>
    with $Provider<MangaDexModel> {
  MangadexProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mangadexProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mangadexHash();

  @$internal
  @override
  $ProviderElement<MangaDexModel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MangaDexModel create(Ref ref) {
    return mangadex(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MangaDexModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MangaDexModel>(value),
    );
  }
}

String _$mangadexHash() => r'7b6fb9f4a398d5d71600401b31d26ee6cf084cb3';

@ProviderFor(mangadexAuth)
final mangadexAuthProvider = MangadexAuthProvider._();

final class MangadexAuthProvider
    extends $FunctionalProvider<MangaDexAuth, MangaDexAuth, MangaDexAuth>
    with $Provider<MangaDexAuth> {
  MangadexAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mangadexAuthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mangadexAuthHash();

  @$internal
  @override
  $ProviderElement<MangaDexAuth> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MangaDexAuth create(Ref ref) {
    return mangadexAuth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MangaDexAuth value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MangaDexAuth>(value),
    );
  }
}

String _$mangadexAuthHash() => r'7e75c8e5b0ef1f89433cc3e32518744778459013';
