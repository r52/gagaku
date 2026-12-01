part of 'model.dart';

@riverpod
class TagList extends _$TagList {
  ///Fetch the global tag list
  @override
  Future<Iterable<Tag>> build() async {
    final api = ref.watch(mangadexProvider);

    final list = await api.getTagList();

    ref.disposeAfter(const Duration(minutes: 60), debugLabel: '$runtimeType');

    return list.data.cast<Tag>();
  }
}
