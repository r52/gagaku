import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/model/singleton_row.dart';
import 'package:objectbox/objectbox.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:gagaku/mangadex/model/types.dart';

part 'config.freezed.dart';
part 'config.g.dart';

@unfreezed
@Entity()
@JsonSerializable()
class MangaDexConfig with _$MangaDexConfig {
  @JsonKey(includeFromJson: false, includeToJson: false)
  @Id()
  int dbid;

  @Transient()
  @LanguageConverter()
  Set<Language> translatedLanguages;

  @Transient()
  @LanguageConverter()
  Set<Language> originalLanguage;

  @Transient()
  Set<ContentRating> contentRating;

  bool dataSaver;

  @Transient()
  Set<String> groupBlacklist;

  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String> get dbTranslatedLanguages => translatedLanguages
      .map((lang) => const LanguageConverter().toJson(lang) as String)
      .toList();

  set dbTranslatedLanguages(List<String> value) {
    translatedLanguages = value.map(const LanguageConverter().fromJson).toSet();
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String> get dbOriginalLanguage => originalLanguage
      .map((lang) => const LanguageConverter().toJson(lang) as String)
      .toList();

  set dbOriginalLanguage(List<String> value) {
    originalLanguage = value.map(const LanguageConverter().fromJson).toSet();
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String> get dbContentRating => contentRating.map((c) => c.name).toList();

  set dbContentRating(List<String> value) {
    contentRating = value.map((c) => ContentRating.values.byName(c)).toSet();
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String> get dbGroupBlacklist => groupBlacklist.toList();

  set dbGroupBlacklist(List<String> value) {
    groupBlacklist = value.toSet();
  }

  MangaDexConfig({
    this.dbid = 0,
    this.translatedLanguages = const {},
    this.originalLanguage = const {},
    this.contentRating = const {
      ContentRating.safe,
      ContentRating.suggestive,
      ContentRating.erotica,
    },
    this.dataSaver = false,
    this.groupBlacklist = const {},
  });

  factory MangaDexConfig.fromJson(Map<String, dynamic> json) =>
      _$MangaDexConfigFromJson(json);

  Map<String, Object?> toJson() => _$MangaDexConfigToJson(this);
}

// keepAlive: the keepAlive mangadexProvider reads it on every request
// (only_use_keep_alive_inside_keep_alive).
@Riverpod(keepAlive: true)
class MdConfig extends _$MdConfig {
  Box<MangaDexConfig> get _box => GagakuData().store.box<MangaDexConfig>();

  @override
  MangaDexConfig build() {
    final cfg = loadSingletonRow(_box, MangaDexConfig.new);

    watchSingletonRow(ref, _box, (row) {
      if (!jsonEquals(row.toJson(), state.toJson())) {
        state = row;
      }
    });

    return cfg;
  }

  MangaDexConfig save(MangaDexConfig update) {
    if (update.dbid == 0) {
      update.dbid = state.dbid;
    }

    _box.put(update);
    return state = update;
  }
}
