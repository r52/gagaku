// ignore_for_file: invalid_annotation_target

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/model/singleton_row.dart';
import 'package:gagaku/objectbox.g.dart' show ExtensionStateDB_;
import 'package:objectbox/objectbox.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'config.freezed.dart';
part 'config.g.dart';

typedef ExtensionStateMap = Map<String, Map<String, dynamic>>;

@unfreezed
abstract class ExtensionConfig with _$ExtensionConfig {
  @Entity(realClass: ExtensionConfig)
  factory ExtensionConfig({
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Id()
    @Default(0)
    int dbid,
    @Default([]) List<String> categoriesToUpdate,
    @Default(true) bool preserveHistory,

    /// Stops reporting chapter reads to tracker extensions. Phrased as a pause
    /// so existing ObjectBox rows, which load a new bool as `false`, keep
    /// updates on.
    @Default(false) bool pauseTrackerUpdates,
  }) = _ExtensionConfig;

  factory ExtensionConfig.fromJson(Map<String, dynamic> json) =>
      _$ExtensionConfigFromJson(json);
}

// keepAlive: the keepAlive WebUpdateFeedController reads it through
// updateFeedCategoriesProvider (only_use_keep_alive_inside_keep_alive).
@Riverpod(keepAlive: true)
class WebConfig extends _$WebConfig {
  Box<ExtensionConfig> get _box => GagakuData().store.box<ExtensionConfig>();

  @override
  ExtensionConfig build() {
    final cfg = loadSingletonRow(_box, ExtensionConfig.new);

    watchSingletonRow(ref, _box, (row) {
      if (!jsonEquals(row.toJson(), state.toJson())) {
        state = row;
      }
    });

    return cfg;
  }

  ExtensionConfig saveWith({
    List<String>? categoriesToUpdate,
    bool? preserveHistory,
    bool? pauseTrackerUpdates,
  }) {
    var update = state;

    if (categoriesToUpdate != null) {
      update = update.copyWith(categoriesToUpdate: categoriesToUpdate);
    }

    if (preserveHistory != null) {
      update = update.copyWith(preserveHistory: preserveHistory);
    }

    if (pauseTrackerUpdates != null) {
      update = update.copyWith(pauseTrackerUpdates: pauseTrackerUpdates);
    }

    return save(update);
  }

  ExtensionConfig save(ExtensionConfig update) {
    if (update.dbid == 0) {
      update.dbid = state.dbid;
    }

    _box.put(update);
    return state = update;
  }
}

@Entity()
class ExtensionStateDB {
  @Id()
  int dbid;

  final bool secure;

  @Transient()
  ExtensionStateMap state;

  ExtensionStateDB({
    this.dbid = 0,
    this.secure = false,
    Map<String, Map<String, dynamic>>? state,
  }) : state = state ?? {};

  String get dbState => json.encode(state);

  set dbState(String value) {
    state = (json.decode(value) as Map<String, dynamic>)
        .cast<String, Map<String, dynamic>>();
  }
}

@Riverpod(keepAlive: true)
class ExtensionState extends _$ExtensionState {
  ExtensionStateDB _fetch() {
    final box = GagakuData().store.box<ExtensionStateDB>();

    final query = box.query(ExtensionStateDB_.secure.equals(false)).build();

    ExtensionStateDB? db;

    db = query.findUnique();
    query.close();

    if (db == null) {
      db = ExtensionStateDB(secure: false);
      box.put(db);
    }

    return db;
  }

  @override
  ExtensionStateDB build() {
    return _fetch();
  }

  dynamic getExtensionState(String sourceId) {
    final result = state.state[sourceId];
    return result;
  }

  void setExtensionState(String sourceId, dynamic data) {
    state.state[sourceId] = data;

    final box = GagakuData().store.box<ExtensionStateDB>();
    box.put(state);
  }

  void resetAllState(String sourceId) {
    state.state.remove(sourceId);

    final box = GagakuData().store.box<ExtensionStateDB>();
    box.put(state);
  }

  void clearAll() {
    state.state.clear();

    final box = GagakuData().store.box<ExtensionStateDB>();
    box.put(state);
  }

  void migrate(String oldId, String newId) {
    if (state.state.containsKey(oldId)) {
      state.state[newId] = state.state.remove(oldId)!;
      final box = GagakuData().store.box<ExtensionStateDB>();
      box.put(state);
    }
  }

  List<String> getStaleKeys(Set<String> validIds) {
    return state.state.keys.where((k) => !validIds.contains(k)).toList();
  }

  void pruneKeys(List<String> staleKeys) {
    bool updated = false;
    for (final key in staleKeys) {
      if (state.state.containsKey(key)) {
        state.state.remove(key);
        updated = true;
      }
    }
    if (updated) {
      final box = GagakuData().store.box<ExtensionStateDB>();
      box.put(state);
    }
  }
}

@Riverpod(keepAlive: true)
class ExtensionSecureState extends _$ExtensionSecureState {
  ExtensionStateDB _fetch() {
    final box = GagakuData().store.box<ExtensionStateDB>();

    final query = box.query(ExtensionStateDB_.secure.equals(true)).build();

    ExtensionStateDB? db;

    db = query.findUnique();
    query.close();

    if (db == null) {
      db = ExtensionStateDB(secure: true);
      box.put(db);
    }

    return db;
  }

  @override
  ExtensionStateDB build() {
    return _fetch();
  }

  dynamic getExtensionState(String sourceId) {
    final result = state.state[sourceId];
    return result;
  }

  void setExtensionState(String sourceId, dynamic data) {
    state.state[sourceId] = data;

    final box = GagakuData().store.box<ExtensionStateDB>();
    box.put(state);
  }

  void clearAll() {
    state.state.clear();

    final box = GagakuData().store.box<ExtensionStateDB>();
    box.put(state);
  }

  void migrate(String oldId, String newId) {
    if (state.state.containsKey(oldId)) {
      state.state[newId] = state.state.remove(oldId)!;
      final box = GagakuData().store.box<ExtensionStateDB>();
      box.put(state);
    }
  }

  List<String> getStaleKeys(Set<String> validIds) {
    return state.state.keys.where((k) => !validIds.contains(k)).toList();
  }

  void pruneKeys(List<String> staleKeys) {
    bool updated = false;
    for (final key in staleKeys) {
      if (state.state.containsKey(key)) {
        state.state.remove(key);
        updated = true;
      }
    }
    if (updated) {
      final box = GagakuData().store.box<ExtensionStateDB>();
      box.put(state);
    }
  }
}
