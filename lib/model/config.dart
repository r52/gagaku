// ignore_for_file: invalid_annotation_target

import 'package:material_ui/material_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/model/singleton_row.dart';
import 'package:gagaku/model/types.dart';
import 'package:objectbox/objectbox.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'config.freezed.dart';
part 'config.g.dart';

enum GridAlbumExtent {
  xsmall(128, 512),
  small(192, 768),
  medium(256, 1024),
  large(512, 2048);

  final double grid;
  final double detailed;

  const GridAlbumExtent(this.grid, this.detailed);
}

@unfreezed
@Entity()
@JsonSerializable()
class GagakuConfig with _$GagakuConfig {
  @JsonKey(includeFromJson: false, includeToJson: false)
  @Id()
  int dbid;

  /// Theme mode
  @Transient()
  ThemeMode themeMode;

  /// Theme color
  @JsonKey(unknownEnumValue: GagakuTheme.lime)
  @Transient()
  GagakuTheme theme;

  /// Grid view size
  @Transient()
  GridAlbumExtent gridAlbumExtent;

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get dbThemeMode => themeMode.name;

  set dbThemeMode(String value) {
    themeMode = ThemeMode.values.byName(value);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get dbTheme => theme.name;

  set dbTheme(String value) {
    theme = GagakuTheme.values.byName(value);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get dbGridAlbumExtent => gridAlbumExtent.name;

  set dbGridAlbumExtent(String value) {
    gridAlbumExtent = GridAlbumExtent.values.byName(value);
  }

  /// Whether to check for updates on startup (default: true)
  bool checkForUpdates;

  /// Update check cooldown in hours: 1 (hourly), 24 (daily), 168 (weekly), 720 (monthly)
  int updateCheckCooldownHours;

  /// Update channel: 'stable' or 'beta' (default: 'stable')
  String updateChannel;

  GagakuConfig({
    this.dbid = 0,
    this.themeMode = ThemeMode.system,
    this.theme = GagakuTheme.lime,
    this.gridAlbumExtent = GridAlbumExtent.medium,
    this.checkForUpdates = true,
    this.updateCheckCooldownHours = 24,
    this.updateChannel = 'stable',
  });

  factory GagakuConfig.fromJson(Map<String, dynamic> json) =>
      _$GagakuConfigFromJson(json);

  Map<String, Object?> toJson() => _$GagakuConfigToJson(this);
}

@riverpod
class GagakuSettings extends _$GagakuSettings {
  Box<GagakuConfig> get _box => GagakuData().store.box<GagakuConfig>();

  /// Fills fields that older rows and backups leave empty, saving the row
  /// when anything changed.
  void _upgrade(GagakuConfig cfg) {
    bool updated = false;

    if (cfg.updateCheckCooldownHours == 0) {
      cfg.updateCheckCooldownHours = 24;
      updated = true;
    }
    if (cfg.updateChannel.isEmpty) {
      cfg.updateChannel = 'stable';
      updated = true;
    }

    if (updated) {
      _box.put(cfg);
    }
  }

  @override
  GagakuConfig build() {
    final cfg = loadSingletonRow(_box, GagakuConfig.new);
    _upgrade(cfg);

    watchSingletonRow(ref, _box, (row) {
      if (!jsonEquals(row.toJson(), state.toJson())) {
        _upgrade(row);
        state = row;
      }
    });

    return cfg;
  }

  GagakuConfig save(GagakuConfig update) {
    if (update.dbid == 0) {
      update.dbid = state.dbid;
    }

    _box.put(update);
    return state = update;
  }
}
