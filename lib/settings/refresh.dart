import 'package:riverpod/riverpod.dart';

import 'package:gagaku/web/model/config.dart';
import 'package:gagaku/web/model/model.dart';

/// Invalidates cached state after a transactional logical-data import.
///
/// Settings, read markers, and MangaDex history watch their ObjectBox rows and
/// pick up imports themselves. What remains here does not:
///
/// - Extension state is an in-memory copy that its notifiers edit in place.
/// - Running extension runtimes were initialized from the old sources and
///   state, so they are reloaded.
void refreshImportedGagakuData(ProviderContainer container) {
  container
    ..invalidate(extensionStateProvider)
    ..invalidate(extensionSecureStateProvider)
    ..invalidate(extensionSourceProvider, asReload: true);
}
