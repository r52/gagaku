import 'dart:convert';

import 'package:objectbox/objectbox.dart';
import 'package:riverpod/riverpod.dart';

/// Returns the only row of [box], storing [create]'s row when there is none.
T loadSingletonRow<T>(Box<T> box, T Function() create) {
  final query = box.query().build();
  final T? row;
  try {
    row = query.findUnique();
  } finally {
    query.close();
  }

  if (row != null) {
    return row;
  }

  final created = create();
  box.put(created);
  return created;
}

/// Calls [onChange] with the stored row after every change to [box], until
/// [ref] is disposed.
///
/// Changes include writes from other isolates and transactions, such as a sync
/// import or a backup restore. The provider's own writes are reported too, so
/// [onChange] should ignore rows that match its current state.
void watchSingletonRow<T>(Ref ref, Box<T> box, void Function(T row) onChange) {
  final subscription = box.query().watch().listen((query) {
    final row = query.findUnique();
    if (row != null) {
      onChange(row);
    }
  });
  ref.onDispose(subscription.cancel);
}

/// Whether two JSON-encodable values encode identically.
///
/// Used for entities without value equality, such as `@unfreezed` configs.
bool jsonEquals(Object? a, Object? b) => jsonEncode(a) == jsonEncode(b);
