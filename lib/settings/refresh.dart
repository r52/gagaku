import 'package:riverpod/riverpod.dart';

import 'package:gagaku/web/model/model.dart';

/// Invalidates cached state after a transactional logical-data import.
///
/// Settings, favorites, read markers, and MangaDex history watch their
/// ObjectBox rows, and extension state is read from its rows on every call,
/// so they pick up imports themselves. Running extension runtimes were
/// initialized from the old sources and state, so they are reloaded.
void refreshImportedGagakuData(ProviderContainer container) {
  container.invalidate(extensionSourceProvider, asReload: true);
}
