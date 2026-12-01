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
ExtensionStateRepository extensionStateRepository(Ref ref) =>
    ExtensionStateRepository(GagakuData().store);

/// Per-extension state that extensions save through Paperback's
/// `getState`/`setState` and `getSecureState`/`setSecureState`.
///
/// Each kind is one [ExtensionStateDB] row, keyed by source id. Every call
/// reads the row, so writes from imports are visible immediately. Extensions
/// keep their own copy and read it from here only when their runtime starts.
///
/// Secure state is synced and backed up like the rest, on purpose, so that
/// extensions stay logged in across devices.
class ExtensionStateRepository {
  ExtensionStateRepository(this._store);

  final Store _store;

  Box<ExtensionStateDB> get _box => _store.box<ExtensionStateDB>();

  /// The stored row, or a new unsaved one.
  ExtensionStateDB _row(bool secure) {
    final query = _box.query(ExtensionStateDB_.secure.equals(secure)).build();
    try {
      return query.findUnique() ?? ExtensionStateDB(secure: secure);
    } finally {
      query.close();
    }
  }

  /// Applies [edit] to the row and saves it if [edit] returns true.
  void _update(bool secure, bool Function(ExtensionStateMap state) edit) {
    _store.runInTransaction(TxMode.write, () {
      final row = _row(secure);
      if (edit(row.state)) {
        _box.put(row);
      }
    });
  }

  dynamic get(String sourceId, {bool secure = false}) =>
      _row(secure).state[sourceId];

  void set(String sourceId, dynamic data, {bool secure = false}) =>
      _update(secure, (state) {
        state[sourceId] = data;
        return true;
      });

  /// Paperback's `resetAllState`. It does not touch secure state.
  void reset(String sourceId) =>
      _update(false, (state) => state.remove(sourceId) != null);

  /// Clears both kinds of state for every extension.
  void clearAll() {
    for (final secure in [false, true]) {
      _update(secure, (state) {
        final changed = state.isNotEmpty;
        state.clear();
        return changed;
      });
    }
  }

  /// Moves both kinds of state from [oldId] to [newId].
  void migrate(String oldId, String newId) {
    for (final secure in [false, true]) {
      _update(secure, (state) {
        if (!state.containsKey(oldId)) {
          return false;
        }
        state[newId] = state.remove(oldId)!;
        return true;
      });
    }
  }

  /// Source ids with stored state that are not in [validIds].
  List<String> staleSourceIds(Set<String> validIds, {bool secure = false}) => [
    for (final id in _row(secure).state.keys)
      if (!validIds.contains(id)) id,
  ];

  void prune(Iterable<String> sourceIds, {bool secure = false}) =>
      _update(secure, (state) {
        var changed = false;
        for (final id in sourceIds) {
          changed = state.remove(id) != null || changed;
        }
        return changed;
      });
}
