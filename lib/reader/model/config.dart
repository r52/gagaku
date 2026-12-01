import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/model/singleton_row.dart';
import 'package:gagaku/reader/model/types.dart';
import 'package:objectbox/objectbox.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'config.freezed.dart';
part 'config.g.dart';

@unfreezed
@Entity()
@JsonSerializable()
class ReaderConfig with _$ReaderConfig {
  @JsonKey(includeFromJson: false, includeToJson: false)
  @Id()
  int dbid;

  /// Reader format
  @Transient()
  ReaderFormat format;

  /// Reader direction
  @Transient()
  ReaderDirection direction;

  /// Displays progress bar if true (default false)
  bool showProgressBar;

  /// Enable click/tap to turn page gesture
  bool clickToTurn;

  /// Enable swipe gestures
  bool swipeGestures;

  /// The number of images/pages to preload
  int precacheCount;

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get dbFormat => format.name;

  set dbFormat(String value) {
    format = ReaderFormat.values.byName(value);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get dbDirection => direction.name;

  set dbDirection(String value) {
    direction = ReaderDirection.values.byName(value);
  }

  ReaderConfig({
    this.dbid = 0,
    this.format = ReaderFormat.single,
    this.direction = ReaderDirection.leftToRight,
    this.showProgressBar = false,
    this.clickToTurn = true,
    this.swipeGestures = true,
    this.precacheCount = 3,
  });

  factory ReaderConfig.fromJson(Map<String, dynamic> json) =>
      _$ReaderConfigFromJson(json);

  Map<String, Object?> toJson() => _$ReaderConfigToJson(this);
}

@riverpod
class ReaderSettings extends _$ReaderSettings {
  Box<ReaderConfig> get _box => GagakuData().store.box<ReaderConfig>();

  @override
  ReaderConfig build() {
    final cfg = loadSingletonRow(_box, ReaderConfig.new);

    watchSingletonRow(ref, _box, (row) {
      if (!jsonEquals(row.toJson(), state.toJson())) {
        state = row;
      }
    });

    return cfg;
  }

  ReaderConfig save(ReaderConfig update) {
    if (update.dbid == 0) {
      update.dbid = state.dbid;
    }

    _box.put(update);
    return state = update;
  }
}
