import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gagaku/about.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/log.dart';
import 'package:gagaku/model/config.dart';
import 'package:gagaku/model/update_metadata.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/update_checker.dart';
import 'package:gagaku/update_installer.dart';
import 'package:gagaku/version.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

void main() {
  setUpAll(() {
    logger = Logger(level: Level.off);
  });

  group('UpdateChecker', () {
    test('stays quiet and does not fetch when update checks are disabled', () {
      final client = _RecordingClient();
      final container = _container(
        settings: GagakuConfig(checkForUpdates: false),
        client: client,
      );
      addTearDown(container.dispose);

      expect(
        container.read(updateCheckerProvider.future),
        completion(isA<UpdateResultUpToDate>()),
      );
      expect(client.requests, isEmpty);
    });

    test('stays quiet and does not fetch outside release builds', () async {
      final client = _RecordingClient((_) => _stableRelease(version: 'v1.0.1'));
      final container = _container(client: client, isReleaseBuild: false);
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultUpToDate>());
      expect((result as UpdateResultUpToDate).checked, isFalse);
      expect(client.requests, isEmpty);
    });

    test('checkNow fetches despite the cooldown and disabled checks', () async {
      final now = DateTime(2026, 7, 5, 12);
      final client = _RecordingClient((_) => _stableRelease(version: 'v1.0.1'));
      final container = _container(
        now: now,
        settings: GagakuConfig(
          checkForUpdates: false,
          updateCheckCooldownHours: 24,
        ),
        metadata: _MemoryUpdateMetadataStore(
          lastUpdateCheck: now.subtract(const Duration(hours: 1)),
        ),
        client: client,
      );
      addTearDown(container.dispose);

      final startup = await container.read(updateCheckerProvider.future);
      expect(startup, isA<UpdateResultUpToDate>());
      expect(client.requests, isEmpty);

      final forced = await container
          .read(updateCheckerProvider.notifier)
          .checkNow();

      expect(forced, isA<UpdateResultAvailable>());
      expect(client.requests, hasLength(1));
      expect(container.read(updateCheckerProvider).value, same(forced));
    });

    test('checkNow does not fetch from non-release builds', () async {
      final client = _RecordingClient();
      final container = _container(client: client, isReleaseBuild: false);
      addTearDown(container.dispose);
      await container.read(updateCheckerProvider.future);

      final result = await container
          .read(updateCheckerProvider.notifier)
          .checkNow();

      expect(result, isA<UpdateResultUpToDate>());
      expect((result as UpdateResultUpToDate).checked, isFalse);
      expect(client.requests, isEmpty);
    });

    test('stays quiet and does not fetch during the cooldown window', () async {
      final now = DateTime(2026, 7, 5, 12);
      final client = _RecordingClient();
      final container = _container(
        now: now,
        settings: GagakuConfig(updateCheckCooldownHours: 24),
        metadata: _MemoryUpdateMetadataStore(
          lastUpdateCheck: now.subtract(const Duration(hours: 23)),
        ),
        client: client,
      );
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultUpToDate>());
      expect((result as UpdateResultUpToDate).checked, isFalse);
      expect(client.requests, isEmpty);
    });

    test('a snoozed update refetches during the cooldown window', () async {
      final now = DateTime(2026, 7, 5, 12);
      final client = _RecordingClient((_) => _stableRelease(version: 'v1.0.1'));
      final metadata = _MemoryUpdateMetadataStore(
        lastUpdateCheck: now.subtract(const Duration(hours: 1)),
        snoozedUpdate: '1.0.1',
      );
      final container = _container(
        now: now,
        settings: GagakuConfig(updateCheckCooldownHours: 24),
        metadata: metadata,
        client: client,
      );
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultAvailable>());
      expect((result as UpdateResultAvailable).info.identity, '1.0.1');
      expect(client.requests, hasLength(1));
      expect(metadata.snoozedUpdate, '1.0.1');
    });

    test(
      'a snoozed beta update is replaced by the current dev-preview',
      () async {
        final now = DateTime(2026, 7, 5, 12);
        final oldSha = 'b' * 40;
        final newSha = 'c' * 40;
        final client = _RecordingClient(
          (_) => _betaReleases(commitSha: newSha),
        );
        final container = _container(
          now: now,
          settings: GagakuConfig(
            updateChannel: 'beta',
            updateCheckCooldownHours: 24,
          ),
          metadata: _MemoryUpdateMetadataStore(
            lastUpdateCheck: now.subtract(const Duration(hours: 1)),
            snoozedUpdate: oldSha,
          ),
          client: client,
        );
        addTearDown(container.dispose);

        final result = await container.read(updateCheckerProvider.future);

        expect(result, isA<UpdateResultAvailable>());
        expect((result as UpdateResultAvailable).info.identity, newSha);
        expect(client.requests, hasLength(1));
      },
    );

    test('checkNow announces a snoozed update again', () async {
      final metadata = _MemoryUpdateMetadataStore(snoozedUpdate: '1.0.1');
      final container = _container(
        metadata: metadata,
        client: _RecordingClient((_) => _stableRelease(version: 'v1.0.1')),
      );
      addTearDown(container.dispose);
      await container.read(updateCheckerProvider.future);

      final result = await container
          .read(updateCheckerProvider.notifier)
          .checkNow();

      expect(result, isA<UpdateResultAvailable>());
      expect(metadata.snoozedUpdate, isNull);
    });

    group('refreshForDialog', () {
      late DateTime now;
      late http.Response Function() respond;
      late _RecordingClient client;
      late _MemoryUpdateMetadataStore metadata;
      late ProviderContainer container;

      setUp(() async {
        now = DateTime(2026, 7, 5, 12);
        respond = () => _stableRelease(version: 'v1.0.1');
        client = _RecordingClient((_) => respond());
        metadata = _MemoryUpdateMetadataStore();
        container = _container(
          settings: GagakuConfig(updateCheckCooldownHours: 24),
          metadata: metadata,
          client: client,
          clock: () => now,
        );
        await container.read(updateCheckerProvider.future);
      });

      tearDown(() => container.dispose());

      UpdateInfo currentInfo() =>
          (container.read(updateCheckerProvider).requireValue
                  as UpdateResultAvailable)
              .info;

      test('reuses release data younger than the cooldown', () async {
        final info = currentInfo();
        now = now.add(const Duration(hours: 23));

        final result = await container
            .read(updateCheckerProvider.notifier)
            .refreshForDialog(info);

        expect(result, same(info));
        expect(client.requests, hasLength(1));
      });

      test('replaces a release superseded after the cooldown', () async {
        final info = currentInfo();
        now = now.add(const Duration(hours: 25));
        respond = () => _stableRelease(version: 'v1.0.2');

        final result = await container
            .read(updateCheckerProvider.notifier)
            .refreshForDialog(info);

        expect(result?.identity, '1.0.2');
        expect(currentInfo().identity, '1.0.2');
        // The dialog announces it, so the startup snackbar must not.
        expect(metadata.snoozedUpdate, '1.0.2');
        expect(client.requests, hasLength(2));

        // The refetch restarts the cooldown.
        now = now.add(const Duration(hours: 1));
        await container
            .read(updateCheckerProvider.notifier)
            .refreshForDialog(result!);
        expect(client.requests, hasLength(2));
      });

      test('keeps the release when the refetch fails', () async {
        final info = currentInfo();
        now = now.add(const Duration(hours: 25));
        respond = () => http.Response('', 503);

        final notifier = container.read(updateCheckerProvider.notifier);
        final result = await notifier.refreshForDialog(info);

        expect(result, same(info));
        expect(currentInfo(), same(info));
        expect(metadata.snoozedUpdate, isNull);

        // A failed refetch does not restart the cooldown.
        await notifier.refreshForDialog(info);
        expect(client.requests, hasLength(3));
      });

      test('clears the update when none remains', () async {
        final info = currentInfo();
        now = now.add(const Duration(hours: 25));
        respond = () => _stableRelease(version: kPackageVersion);

        final result = await container
            .read(updateCheckerProvider.notifier)
            .refreshForDialog(info);

        expect(result, isNull);
        expect(
          container.read(updateCheckerProvider).requireValue,
          isA<UpdateResultUpToDate>(),
        );
      });
    });

    test('ignore leaves a different available release in place', () async {
      final container = _container(
        client: _RecordingClient((_) => _stableRelease(version: 'v1.0.1')),
      );
      addTearDown(container.dispose);
      await container.read(updateCheckerProvider.future);

      await container
          .read(updateCheckerProvider.notifier)
          .ignore(
            UpdateInfo(
              version: '1.0.0',
              releaseUrl: 'https://example.com/release',
              publishedAt: DateTime(2026, 7, 5),
            ),
          );

      expect(
        container.read(updateCheckerProvider).value,
        isA<UpdateResultAvailable>(),
      );
    });

    test(
      'stable channel returns checked up-to-date for the current version',
      () async {
        final client = _RecordingClient(
          (_) => _stableRelease(version: kPackageVersion),
        );
        final container = _container(client: client);
        addTearDown(container.dispose);

        final result = await container.read(updateCheckerProvider.future);

        expect(result, isA<UpdateResultUpToDate>());
        expect((result as UpdateResultUpToDate).checked, isTrue);
        expect(
          client.requests.single.url.path,
          '/repos/r52/gagaku/releases/latest',
        );
        expect(client.closed, isTrue);
      },
    );

    test('stable channel surfaces a newer release', () async {
      final client = _RecordingClient(
        (_) => _stableRelease(version: 'v1.0.1', withAndroidAsset: true),
      );
      final container = _container(client: client);
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultAvailable>());
      final info = (result as UpdateResultAvailable).info;
      expect(info.version, '1.0.1');
      expect(info.androidAsset?.downloadUrl.path, endsWith('/app-release.apk'));
      expect(info.androidAsset?.size, 12345);
      expect(info.androidAsset?.sha256Digest, 'a' * 64);
    });

    test('stable channel ignores malformed Android release assets', () async {
      final client = _RecordingClient(
        (_) => _jsonResponse(
          _release(
            tagName: 'v1.0.1',
            name: 'v1.0.1',
            body: '',
            assets: [_androidAsset(digest: 'not-a-digest')],
          ),
        ),
      );
      final container = _container(client: client);
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultAvailable>());
      expect((result as UpdateResultAvailable).info.androidAsset, isNull);
    });

    test('stable channel recognizes an ignored newer release', () async {
      final client = _RecordingClient((_) => _stableRelease(version: 'v1.0.1'));
      final container = _container(
        metadata: _MemoryUpdateMetadataStore(ignoredUpdates: {'1.0.1'}),
        client: client,
      );
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultIgnored>());
      expect((result as UpdateResultIgnored).info.version, '1.0.1');
    });

    test(
      'stable channel treats fetch failures as a quiet unchecked result',
      () async {
        final client = _RecordingClient((_) => http.Response('nope', 500));
        final container = _container(client: client);
        addTearDown(container.dispose);

        final result = await container.read(updateCheckerProvider.future);

        expect(result, isA<UpdateResultUpToDate>());
        expect((result as UpdateResultUpToDate).checked, isFalse);
      },
    );

    test('stable channel rejects malformed remote versions quietly', () async {
      final client = _RecordingClient(
        (_) => _stableRelease(version: '1.nope.1'),
      );
      final container = _container(client: client);
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultUpToDate>());
      expect((result as UpdateResultUpToDate).checked, isFalse);
    });

    test(
      'beta channel returns checked up-to-date for the current commit',
      () async {
        final client = _RecordingClient(
          (_) => _betaReleases(commitSha: kCommitSha),
        );
        final container = _container(
          settings: GagakuConfig(updateChannel: 'beta'),
          client: client,
        );
        addTearDown(container.dispose);

        final result = await container.read(updateCheckerProvider.future);

        expect(result, isA<UpdateResultUpToDate>());
        expect((result as UpdateResultUpToDate).checked, isTrue);
        expect(client.requests.single.url.path, '/repos/r52/gagaku/releases');
      },
    );

    test('beta channel surfaces a different dev-preview commit', () async {
      final remoteSha = 'f' * 40;
      final client = _RecordingClient(
        (_) => _betaReleases(commitSha: remoteSha),
      );
      final container = _container(
        settings: GagakuConfig(updateChannel: 'beta'),
        client: client,
      );
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultAvailable>());
      final info = (result as UpdateResultAvailable).info;
      expect(info.commitSha, remoteSha);
      expect(info.version, 'Dev Preview Build');
      expect(info.androidAsset, isNotNull);
    });

    test('beta channel reads the dev-preview build timestamp', () async {
      final client = _RecordingClient(
        (_) => _betaReleases(
          commitSha: 'f' * 40,
          buildTimestamp: '2999-01-02T03:04:05Z',
        ),
      );
      final container = _container(
        settings: GagakuConfig(updateChannel: 'beta'),
        client: client,
      );
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultAvailable>());
      expect(
        (result as UpdateResultAvailable).info.buildTimestamp,
        DateTime.utc(2999, 1, 2, 3, 4, 5),
      );
    });

    test('beta channel recognizes an ignored dev-preview commit', () async {
      final remoteSha = 'f' * 40;
      final client = _RecordingClient(
        (_) => _betaReleases(commitSha: remoteSha),
      );
      final container = _container(
        settings: GagakuConfig(updateChannel: 'beta'),
        metadata: _MemoryUpdateMetadataStore(ignoredUpdates: {remoteSha}),
        client: client,
      );
      addTearDown(container.dispose);

      final result = await container.read(updateCheckerProvider.future);

      expect(result, isA<UpdateResultIgnored>());
      expect((result as UpdateResultIgnored).info.commitSha, remoteSha);
    });

    test(
      'beta channel ignores dev-preview releases without commit metadata',
      () async {
        final client = _RecordingClient(
          (_) => _jsonResponse([
            _release(tagName: 'dev-preview', body: 'No commit here'),
          ]),
        );
        final container = _container(
          settings: GagakuConfig(updateChannel: 'beta'),
          client: client,
        );
        addTearDown(container.dispose);

        final result = await container.read(updateCheckerProvider.future);

        expect(result, isA<UpdateResultUpToDate>());
        expect((result as UpdateResultUpToDate).checked, isFalse);
      },
    );
  });

  group('stable version comparison', () {
    test('uses semver precedence for prerelease and build metadata', () {
      expect(
        isStableUpdateAvailable(
          currentVersion: '1.0.1-dev.1',
          remoteVersion: '1.0.1',
        ),
        isTrue,
      );
      expect(
        isStableUpdateAvailable(
          currentVersion: '1.0.0+1',
          remoteVersion: '1.0.0+2',
        ),
        isFalse,
      );
      expect(
        isStableUpdateAvailable(
          currentVersion: '1.0.1',
          remoteVersion: '1.0.1-dev.1',
        ),
        isFalse,
      );
    });

    test('normalizes only a leading release tag v', () {
      expect(normalizeStableVersion('v1.2.3'), '1.2.3');
      expect(normalizeStableVersion('V1.2.3'), '1.2.3');
      expect(normalizeStableVersion('1.2.3+preview'), '1.2.3+preview');
    });
  });

  group('beta build comparison', () {
    final localSha = 'a' * 40;
    final remoteSha = 'b' * 40;
    const localBuilt = '2026-12-04T10:00:00.000Z';

    bool check({
      String currentCommitSha = '',
      String currentBuildTimestamp = localBuilt,
      String? remoteCommitSha = '',
      DateTime? remoteBuildTimestamp,
    }) => isBetaUpdateAvailable(
      currentCommitSha: currentCommitSha.isEmpty ? localSha : currentCommitSha,
      currentBuildTimestamp: currentBuildTimestamp,
      remoteCommitSha: remoteCommitSha == '' ? remoteSha : remoteCommitSha,
      remoteBuildTimestamp: remoteBuildTimestamp,
    );

    test('offers a newer build from another commit', () {
      expect(
        check(remoteBuildTimestamp: DateTime.utc(2026, 12, 4, 10, 0, 1)),
        isTrue,
      );
    });

    test('stays quiet for an older or same-time build', () {
      expect(check(remoteBuildTimestamp: DateTime.utc(2026, 12, 3)), isFalse);
      expect(
        check(remoteBuildTimestamp: DateTime.utc(2026, 12, 4, 10)),
        isFalse,
      );
    });

    test('stays quiet for the same commit', () {
      expect(
        check(
          remoteCommitSha: localSha,
          remoteBuildTimestamp: DateTime.utc(2027),
        ),
        isFalse,
      );
    });

    test('falls back to the commit when a build time is unknown', () {
      expect(check(), isTrue);
      expect(
        check(
          currentBuildTimestamp: '2026-12-04T10:00:00.000',
          remoteBuildTimestamp: DateTime.utc(2026, 12, 3),
        ),
        isTrue,
      );
    });

    test('stays quiet without commit metadata', () {
      expect(check(currentCommitSha: 'unknown'), isFalse);
      expect(check(remoteCommitSha: null), isFalse);
    });

    test('parses only timestamps with a UTC offset', () {
      expect(
        parseBuildTimestamp('2026-12-04T10:00:00Z'),
        DateTime.utc(2026, 12, 4, 10),
      );
      expect(
        parseBuildTimestamp('2026-12-04T19:00:00+09:00'),
        DateTime.utc(2026, 12, 4, 10),
      );
      expect(parseBuildTimestamp('2026-12-04T10:00:00'), isNull);
      expect(parseBuildTimestamp('not a date'), isNull);
    });
  });

  group('main update UX predicate', () {
    test('records only successful no-update and ignored checks', () {
      final info = UpdateInfo(
        version: '1.0.1',
        releaseUrl: 'https://example.com/release',
        publishedAt: DateTime(2026, 7, 5),
      );

      expect(shouldRecordUpdateCheck(const UpdateResultUpToDate()), isFalse);
      expect(
        shouldRecordUpdateCheck(const UpdateResultUpToDate(checked: true)),
        isTrue,
      );
      expect(shouldRecordUpdateCheck(UpdateResultIgnored(info)), isTrue);
      expect(shouldRecordUpdateCheck(UpdateResultAvailable(info)), isFalse);
    });
  });

  group('update dialog UX', () {
    testWidgets('Android APK releases offer Download and update', (
      tester,
    ) async {
      await LocaleSettings.setLocale(AppLocale.en);
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      await tester.pumpWidget(
        ProviderScope(
          child: TranslationProvider(
            child: MaterialApp(
              home: Builder(
                builder: (context) => TextButton(
                  onPressed: () {
                    showUpdateDialog(
                      context,
                      UpdateInfo(
                        version: '1.0.1',
                        releaseUrl: 'https://example.com/release',
                        publishedAt: DateTime(2026, 7, 5),
                        androidAsset: AndroidUpdateAsset(
                          downloadUrl: Uri.parse(
                            'https://github.com/r52/gagaku/releases/download/v1.0.1/app-release.apk',
                          ),
                          size: 12345,
                          sha256Digest: 'a' * 64,
                        ),
                      ),
                    );
                  },
                  child: const Text('Open update dialog'),
                ),
              ),
            ),
          ),
        ),
      );

      try {
        await tester.tap(find.text('Open update dialog'));
        await tester.pumpAndSettle();
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }

      expect(find.text('Download and update'), findsOneWidget);
      expect(find.text('Download'), findsNothing);
    });

    testWidgets('snackbar View opens the update dialog', (tester) async {
      await LocaleSettings.setLocale(AppLocale.en);
      var dismissed = 0;
      var snoozed = 0;

      await tester.pumpWidget(
        ProviderScope(
          child: TranslationProvider(
            child: MaterialApp(
              home: Scaffold(
                body: Builder(
                  builder: (context) {
                    return TextButton(
                      onPressed: () {
                        showUpdateSnackBar(
                          context,
                          UpdateInfo(
                            version: '1.0.1',
                            releaseUrl: 'https://example.com/release',
                            publishedAt: DateTime(2026, 7, 5),
                          ),
                          onDismissed: () {
                            dismissed++;
                          },
                          onNotNow: () {
                            snoozed++;
                          },
                        );
                      },
                      child: const Text('Show update snackbar'),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show update snackbar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('View'));
      await tester.pumpAndSettle();

      expect(dismissed, 0);
      expect(find.text('Update Available'), findsOneWidget);

      await tester.tap(find.text('Not Now'));
      await tester.pumpAndSettle();

      expect(snoozed, 1);
      expect(find.text('Update Available'), findsNothing);
    });

    testWidgets('dismissed snackbar snoozes the available update', (
      tester,
    ) async {
      await LocaleSettings.setLocale(AppLocale.en);
      var dismissed = 0;

      await tester.pumpWidget(
        ProviderScope(
          child: TranslationProvider(
            child: MaterialApp(
              home: Scaffold(
                body: Builder(
                  builder: (context) {
                    return TextButton(
                      onPressed: () {
                        showUpdateSnackBar(
                          context,
                          UpdateInfo(
                            version: '1.0.1',
                            releaseUrl: 'https://example.com/release',
                            publishedAt: DateTime(2026, 7, 5),
                          ),
                          onDismissed: () {
                            dismissed++;
                          },
                        );
                      },
                      child: const Text('Show update snackbar'),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show update snackbar'));
      await tester.pump();
      ScaffoldMessenger.of(tester.element(find.text('Show update snackbar')))
          .hideCurrentSnackBar();
      await tester.pumpAndSettle();

      expect(dismissed, 1);
    });

    testWidgets('Not Now snoozes the available update dialog', (tester) async {
      await LocaleSettings.setLocale(AppLocale.en);
      var snoozed = 0;

      await tester.pumpWidget(
        ProviderScope(
          child: TranslationProvider(
            child: MaterialApp(
              home: Builder(
                builder: (context) {
                  return TextButton(
                    onPressed: () {
                      showUpdateDialog(
                        context,
                        UpdateInfo(
                          version: '1.0.1',
                          releaseUrl: 'https://example.com/release',
                          publishedAt: DateTime(2026, 7, 5),
                        ),
                        onNotNow: () {
                          snoozed++;
                        },
                      );
                    },
                    child: const Text('Open update dialog'),
                  );
                },
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open update dialog'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Not Now'));
      await tester.pumpAndSettle();

      expect(snoozed, 1);
      expect(find.text('Update Available'), findsNothing);
    });

    testWidgets('Ignore stores the release and clears the available update', (
      tester,
    ) async {
      await LocaleSettings.setLocale(AppLocale.en);
      final now = DateTime(2026, 7, 5, 12);
      final metadata = _MemoryUpdateMetadataStore(snoozedUpdate: '1.0.1');
      final container = _container(
        now: now,
        metadata: metadata,
        client: _RecordingClient((_) => _stableRelease(version: 'v1.0.1')),
      );
      addTearDown(container.dispose);
      final result = await tester.runAsync(
        () => container.read(updateCheckerProvider.future),
      );
      final info = (result! as UpdateResultAvailable).info;

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: TranslationProvider(
            child: MaterialApp(
              home: Builder(
                builder: (context) => TextButton(
                  onPressed: () => showUpdateDialog(context, info),
                  child: const Text('Open update dialog'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open update dialog'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ignore This Version'));
      await tester.pumpAndSettle();

      expect(metadata.ignoredUpdates, {'1.0.1'});
      expect(metadata.lastUpdateCheck, now);
      expect(metadata.snoozedUpdate, isNull);
      expect(find.text('Update Available'), findsNothing);
      // The navigation badges watch this state.
      expect(
        container.read(updateCheckerProvider).value,
        isA<UpdateResultIgnored>(),
      );
    });
  });

  group('About dialog update button', () {
    late DateTime now;
    late http.Response Function() respond;
    late ProviderContainer container;

    setUp(() {
      now = DateTime(2026, 7, 5, 12);
      respond = () => _stableRelease(version: 'v1.0.1');
      container = _container(
        settings: GagakuConfig(updateCheckCooldownHours: 24),
        client: _RecordingClient((_) => respond()),
        clock: () => now,
      );
    });

    tearDown(() => container.dispose());

    Future<void> openAbout(WidgetTester tester) async {
      await LocaleSettings.setLocale(AppLocale.en);
      final result = await tester.runAsync(
        () => container.read(updateCheckerProvider.future),
      );
      final info = (result! as UpdateResultAvailable).info;

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: TranslationProvider(
            child: MaterialApp(
              navigatorKey: rootNavigatorKey,
              home: Scaffold(
                body: Consumer(
                  builder: (context, ref, _) => TextButton(
                    onPressed: () => showGagakuAboutDialog(context, ref, info),
                    child: const Text('Open about'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open about'));
      await tester.pumpAndSettle();
    }

    testWidgets('opens the refreshed release after the cooldown', (
      tester,
    ) async {
      await openAbout(tester);
      now = now.add(const Duration(hours: 25));
      respond = () => _stableRelease(version: 'v1.0.2');

      await tester.tap(find.widgetWithText(FilledButton, 'Update Available'));
      await tester.pumpAndSettle();

      expect(find.byType(AboutDialog), findsNothing);
      expect(find.textContaining('Available: 1.0.2'), findsOneWidget);
    });

    testWidgets('reports when the update no longer applies', (tester) async {
      await openAbout(tester);
      now = now.add(const Duration(hours: 25));
      respond = () => _stableRelease(version: kPackageVersion);

      await tester.tap(find.widgetWithText(FilledButton, 'Update Available'));
      await tester.pumpAndSettle();

      expect(find.byType(AboutDialog), findsNothing);
      expect(find.text('Update Available'), findsNothing);
      expect(find.text('No new updates found'), findsOneWidget);
    });
  });
}

ProviderContainer _container({
  GagakuConfig? settings,
  UpdateMetadataStore? metadata,
  _RecordingClient? client,
  DateTime? now,
  DateTime Function()? clock,
  bool isReleaseBuild = true,
}) {
  final updateClient = client ?? _RecordingClient();
  return ProviderContainer(
    overrides: [
      gagakuSettingsProvider.overrideWithValue(settings ?? GagakuConfig()),
      updateMetadataStoreProvider.overrideWithValue(
        metadata ?? _MemoryUpdateMetadataStore(),
      ),
      updateCheckerHttpClientFactoryProvider.overrideWithValue(
        () => updateClient,
      ),
      updateCheckerNowProvider.overrideWithValue(
        clock ?? () => now ?? DateTime.now(),
      ),
      updateCheckerIsReleaseBuildProvider.overrideWithValue(isReleaseBuild),
    ],
  );
}

final class _MemoryUpdateMetadataStore implements UpdateMetadataStore {
  _MemoryUpdateMetadataStore({
    this.lastUpdateCheck,
    this.snoozedUpdate,
    Set<String>? ignoredUpdates,
  }) : _ignoredUpdates = ignoredUpdates ?? {};

  @override
  DateTime? lastUpdateCheck;

  @override
  String? snoozedUpdate;

  final Set<String> _ignoredUpdates;

  @override
  Set<String> get ignoredUpdates => Set.unmodifiable(_ignoredUpdates);

  @override
  Future<void> recordUpdateCheck(DateTime checkedAt) async {
    lastUpdateCheck = checkedAt;
    snoozedUpdate = null;
  }

  @override
  Future<void> snoozeUpdate(String update) async {
    snoozedUpdate = update;
  }

  @override
  Future<void> clearSnoozedUpdate() async {
    snoozedUpdate = null;
  }

  @override
  Future<void> ignoreUpdate(String update, DateTime checkedAt) async {
    _ignoredUpdates.add(update);
    lastUpdateCheck = checkedAt;
    snoozedUpdate = null;
  }
}

http.Response _stableRelease({
  required String version,
  bool withAndroidAsset = false,
}) {
  return _jsonResponse(
    _release(
      tagName: version,
      name: version,
      body: '',
      assets: withAndroidAsset ? [_androidAsset()] : null,
    ),
  );
}

http.Response _betaReleases({
  required String commitSha,
  String? buildTimestamp,
}) {
  return _jsonResponse([
    _release(tagName: 'v1.0.1', name: 'Stable', body: ''),
    _release(
      tagName: 'dev-preview',
      name: 'Dev Preview Build',
      body: [
        'Built from commit $commitSha',
        if (buildTimestamp != null) 'Built at $buildTimestamp',
      ].join('\n'),
      assets: [_androidAsset()],
    ),
  ]);
}

Map<String, Object?> _release({
  required String tagName,
  String? name,
  String? body,
  List<Map<String, Object?>>? assets,
}) {
  return {
    'tag_name': tagName,
    'name': name,
    'body': body,
    'html_url': 'https://github.com/r52/gagaku/releases/tag/$tagName',
    'published_at': '2026-07-05T12:00:00Z',
    'assets': ?assets,
  };
}

Map<String, Object?> _androidAsset({String? digest}) {
  return {
    'name': 'app-release.apk',
    'state': 'uploaded',
    'content_type': 'application/vnd.android.package-archive',
    'browser_download_url': 'https://github.com/r52/gagaku/releases/download/v1.0.1/app-release.apk',
    'size': 12345,
    'digest': digest ?? 'sha256:${'a' * 64}',
  };
}

http.Response _jsonResponse(Object? body) {
  return http.Response(
    jsonEncode(body),
    200,
    headers: {'content-type': 'application/json'},
  );
}

class _RecordingClient extends http.BaseClient {
  _RecordingClient([this._handler]);

  final FutureOr<http.Response> Function(http.BaseRequest request)? _handler;
  final List<http.BaseRequest> requests = [];
  bool closed = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    requests.add(request);
    final response =
        await (_handler?.call(request) ??
            Future<http.Response>.error(
              StateError('Unexpected request: $request'),
            ));
    return http.StreamedResponse(
      Stream.value(response.bodyBytes),
      response.statusCode,
      contentLength: response.contentLength,
      request: request,
      headers: response.headers,
      isRedirect: response.isRedirect,
      persistentConnection: response.persistentConnection,
      reasonPhrase: response.reasonPhrase,
    );
  }

  @override
  void close() {
    closed = true;
    super.close();
  }
}
