import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/log.dart';
import 'package:gagaku/util/exception.dart';
import 'package:gagaku/web/frontpage.dart';
import 'package:gagaku/web/model/model.dart';
import 'package:gagaku/web/model/types.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logger/logger.dart';

void main() {
  testWidgets('Cloudflare homepage errors offer retry without another solve', (
    tester,
  ) async {
    final source = WebSourceInfo(
      id: 'test-source',
      name: 'Test Source',
      repo: 'test-repo',
      baseUrl: 'https://example.com',
      icon: '',
      capabilities: const [SourceIntents.cloudflareBypassRequired],
    );
    late _RetryingExtensionSource notifier;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          extensionSourceProvider(source.id)
              .overrideWith(() => notifier = _RetryingExtensionSource(source)),
        ],
        child: TranslationProvider(
          child: MaterialApp(
            home: Scaffold(body: ExtensionHomeWidget(source: source)),
          ),
        ),
      ),
    );
    await tester.pump();
    await _flushAsync(tester);

    expect(notifier._calls, 1);
    expect(find.text(t.ui.retry), findsOneWidget);
    expect(find.text(t.webSources.source.cloudflareResolve), findsOneWidget);
    expect(find.byType(LoadingIndicator), findsNothing);

    await tester.tap(find.text(t.ui.retry));
    await tester.pump();
    await _flushAsync(tester);

    expect(notifier._calls, 2);
    expect(find.text(t.ui.retry), findsNothing);
    expect(find.text(t.webSources.source.cloudflareResolve), findsNothing);

    await tester.pump(const Duration(seconds: 5));
  });

  group('section failures', () {
    setUpAll(() => logger = Logger(level: Level.off));

    final source = WebSourceInfo(
      id: 'test-source',
      name: 'Test Source',
      repo: 'test-repo',
      baseUrl: 'https://example.com',
      icon: '',
      capabilities: const [SourceIntents.discoverSections],
    );

    Future<_SectionedExtensionSource> pumpHome(
      WidgetTester tester,
      Map<String, List<Object?>> outcomes,
    ) async {
      // Tall enough to build every section.
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(800, 1600);
      addTearDown(tester.view.reset);
      late _SectionedExtensionSource notifier;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            extensionSourceProvider(source.id).overrideWith(
              () => notifier = _SectionedExtensionSource(source, outcomes),
            ),
          ],
          child: TranslationProvider(
            child: MaterialApp(home: ExtensionHomeWidget(source: source)),
          ),
        ),
      );
      await tester.pump();
      await _flushAsync(tester);
      return notifier;
    }

    testWidgets('keep the other sections and retry only the failed one', (
      tester,
    ) async {
      final notifier = await pumpHome(tester, {
        'first': [null],
        'broken': [
          const FormatException('bad item'),
          StateError('again'),
          null,
        ],
        'last': [null],
      });

      expect(notifier._calls, ['first', 'broken', 'last']);
      for (final id in ['first', 'broken', 'last']) {
        expect(find.text('Section $id'), findsOneWidget);
      }
      expect(find.text('Genre first'), findsOneWidget);
      expect(find.text('Genre last'), findsOneWidget);
      expect(find.textContaining('bad item'), findsOneWidget);

      final gate = notifier._gate = Completer();
      await tester.tap(find.text(t.ui.retry));
      await tester.pump();
      expect(find.byType(LoadingIndicator), findsOneWidget);
      expect(find.text('Genre first'), findsOneWidget);
      gate.complete();
      await _flushAsync(tester);
      expect(find.textContaining('again'), findsOneWidget);

      await tester.tap(find.text(t.ui.retry));
      await tester.pump();
      await _flushAsync(tester);
      expect(find.text(t.ui.retry), findsNothing);
      expect(find.text('Genre broken'), findsOneWidget);
      expect(notifier._sectionLoads, 1);
      expect(notifier._calls, ['first', 'broken', 'last', 'broken', 'broken']);
    });

    testWidgets('from Cloudflare fail the whole page', (tester) async {
      final notifier = await pumpHome(tester, {
        'first': [null],
        'blocked': [const CloudflareBypassException()],
        'last': [null],
      });

      expect(notifier._calls, ['first', 'blocked']);
      expect(find.text('Section first'), findsNothing);
      expect(find.text(t.webSources.source.cloudflareResolve), findsOneWidget);
      expect(find.text(t.ui.retry), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('leaving during a retry is safe', (tester) async {
      final notifier = await pumpHome(tester, {
        'broken': [const FormatException('bad item'), null],
      });
      final gate = notifier._gate = Completer();
      await tester.tap(find.text(t.ui.retry));
      await tester.pumpWidget(const SizedBox());
      gate.complete();
      await _flushAsync(tester);
      expect(tester.takeException(), isNull);
    });
  });
}

Future<void> _flushAsync(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 20)),
  );
  await tester.pump();
}

class _RetryingExtensionSource extends ExtensionSource {
  _RetryingExtensionSource(this.source);

  final WebSourceInfo source;
  int _calls = 0;

  @override
  Future<WebSourceInfo> build(String sourceId) async => source;

  @override
  Future<List<DiscoverSection>> getDiscoverSections() async {
    _calls++;
    if (_calls == 1) {
      throw const CloudflareBypassException();
    }
    return const [];
  }
}

/// Serves one genre per section. [_outcomes] lists each section's results in
/// call order: an error to throw, or null to succeed.
class _SectionedExtensionSource extends ExtensionSource {
  _SectionedExtensionSource(this.source, this._outcomes);

  final WebSourceInfo source;
  final Map<String, List<Object?>> _outcomes;
  final _calls = <String>[];
  int _sectionLoads = 0;

  /// Holds section loads until completed.
  Completer<void>? _gate;

  @override
  Future<WebSourceInfo> build(String sourceId) async => source;

  @override
  Future<List<DiscoverSection>> getDiscoverSections() async {
    _sectionLoads++;
    return [
      for (final id in _outcomes.keys)
        DiscoverSection(
          id: id,
          title: 'Section $id',
          type: DiscoverSectionType.genres,
        ),
    ];
  }

  @override
  Future<PagedResults<DiscoverSectionItem>> getDiscoverSectionItems(
    DiscoverSection section,
    dynamic metadata,
  ) async {
    final attempt = _calls.where((id) => id == section.id).length;
    _calls.add(section.id);
    await _gate?.future;
    if (_outcomes[section.id]![attempt] case final error?) throw error;
    return PagedResults(
      items: [
        DiscoverSectionItem.genresCarouselItem(
          searchQuery: const SearchQuery(title: ''),
          name: 'Genre ${section.id}',
        ),
      ],
    );
  }
}
