import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/routes.dart';
import 'package:gagaku/model/update_metadata.dart';
import 'package:gagaku/update_checker.dart';
import 'package:gagaku/version.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

void showGagakuAboutDialog(
  BuildContext context,
  WidgetRef ref,
  UpdateInfo? updateInfo,
) {
  final t = context.t;
  // Capture services before the dialog opens: its originating shell may later
  // be disposed while the root navigator still owns the dialog.
  final metadata = ref.read(updateMetadataStoreProvider);
  final now = ref.read(updateCheckerNowProvider);
  final checker = ref.read(updateCheckerProvider.notifier);

  showAboutDialog(
    context: context,
    applicationIcon: const CircleAvatar(
      foregroundImage: AssetImage('assets/icon.png'),
    ),
    applicationName: kPackageName,
    applicationVersion: kPackageVersion,
    applicationLegalese: '\u{a9} 2025 r52',
    children: [
      if (updateInfo != null) ...[
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: _UpdateAvailableButton(
            info: updateInfo,
            refresh: checker.refreshForDialog,
            metadata: metadata,
            now: now,
          ),
        ),
        const SizedBox(height: 4),
      ],
      const SizedBox(height: 4),
      Text(t.about.flutter(version: kFlutterFrameworkVersion)),
      const SizedBox(height: 4),
      Text(t.about.dart(version: kFlutterDartSdkVersion)),
      const SizedBox(height: 4),
      Text(t.about.builtOn(timestamp: kBuildTimestamp)),
      const SizedBox(height: 4),
      Text(t.about.license),
      const SizedBox(height: 4),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton(
          onPressed: () =>
              launchUrl(Uri.parse('https://github.com/r52/gagaku')),
          child: Text(t.about.sourceCode),
        ),
      ),
    ],
  );
}

/// Opens the update dialog from the About dialog, refreshing release data
/// older than the cooldown first.
class _UpdateAvailableButton extends HookWidget {
  const _UpdateAvailableButton({
    required this.info,
    required this.refresh,
    required this.metadata,
    required this.now,
  });

  final UpdateInfo info;
  final Future<UpdateInfo?> Function(UpdateInfo info) refresh;
  final UpdateMetadataStore metadata;
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final refreshing = useState(false);

    return FilledButton.tonalIcon(
      onPressed: refreshing.value
          ? null
          : () async {
              refreshing.value = true;
              final UpdateInfo? current;
              try {
                current = await refresh(info);
              } finally {
                if (context.mounted) refreshing.value = false;
              }
              if (!context.mounted) return;
              Navigator.of(context).pop();

              final navContext = rootNavigatorKey.currentContext;
              if (navContext == null || !navContext.mounted) return;
              if (current == null) {
                ScaffoldMessenger.of(navContext)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(t.updates.noUpdatesFound)),
                  );
                return;
              }
              showUpdateDialog(
                navContext,
                current,
                onNotNow: () => metadata.snoozeUpdate(current!.identity),
                onDownload: () => metadata.recordUpdateCheck(now()),
              );
            },
      icon: refreshing.value
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.system_update),
      label: Text(t.updates.updateAvailableTitle),
    );
  }
}
