import 'package:gagaku/model/model.dart';
import 'package:hive_ce/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

const updateLastCheckHiveKey = 'update_last_check';
const updateIgnoredVersionsHiveKey = 'update_ignored_versions';
const updateSnoozedHiveKey = 'update_snoozed';

abstract interface class UpdateMetadataStore {
  DateTime? get lastUpdateCheck;

  Set<String> get ignoredUpdates;

  /// The release the user deferred with "Not now" or by dismissing its
  /// snackbar, or `null` when no update is waiting for a decision.
  String? get snoozedUpdate;

  /// Records a settled check and clears any snoozed update.
  Future<void> recordUpdateCheck(DateTime checkedAt);

  /// Marks [update] as announced but not acted on. The cooldown does not
  /// apply while an update is snoozed.
  Future<void> snoozeUpdate(String update);

  /// Clears the snoozed update so the next available result is announced.
  Future<void> clearSnoozedUpdate();

  /// Ignores [update], records the check, and clears any snoozed update.
  Future<void> ignoreUpdate(String update, DateTime checkedAt);
}

final updateMetadataStoreProvider = Provider<UpdateMetadataStore>(
  (ref) => const HiveUpdateMetadataStore(),
);

final class HiveUpdateMetadataStore implements UpdateMetadataStore {
  const HiveUpdateMetadataStore();

  Box<dynamic> get _box => Hive.box(gagakuLocalBox);

  @override
  DateTime? get lastUpdateCheck {
    return switch (_box.get(updateLastCheckHiveKey)) {
      final DateTime value => value,
      final String value => DateTime.tryParse(value),
      _ => null,
    };
  }

  @override
  Set<String> get ignoredUpdates {
    return switch (_box.get(updateIgnoredVersionsHiveKey)) {
      final Iterable<dynamic> values => values.whereType<String>().toSet(),
      _ => const <String>{},
    };
  }

  @override
  String? get snoozedUpdate {
    return switch (_box.get(updateSnoozedHiveKey)) {
      final String value when value.isNotEmpty => value,
      _ => null,
    };
  }

  @override
  Future<void> recordUpdateCheck(DateTime checkedAt) async {
    await _box.put(updateLastCheckHiveKey, checkedAt);
    await _box.delete(updateSnoozedHiveKey);
  }

  @override
  Future<void> snoozeUpdate(String update) {
    return _box.put(updateSnoozedHiveKey, update);
  }

  @override
  Future<void> clearSnoozedUpdate() {
    return _box.delete(updateSnoozedHiveKey);
  }

  @override
  Future<void> ignoreUpdate(String update, DateTime checkedAt) async {
    final updates = {...ignoredUpdates, update};
    await _box.putAll({
      updateIgnoredVersionsHiveKey: updates.toList(),
      updateLastCheckHiveKey: checkedAt,
    });
    await _box.delete(updateSnoozedHiveKey);
  }
}
