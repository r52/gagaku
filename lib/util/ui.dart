import 'package:animations/animations.dart';
import 'package:gagaku/util/riverpod.dart';
import 'package:flutter/foundation.dart' show precisionErrorTolerance;
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gagaku/i18n/strings.g.dart';
import 'package:gagaku/model/common.dart';
import 'package:gagaku/model/config.dart';
import 'package:gagaku/log.dart';
import 'package:gagaku/util/util.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod/misc.dart';
import 'package:url_launcher/url_launcher.dart' show launchUrl;

typedef CtxCallback = void Function(BuildContext);

class MouseTouchScrollBehavior extends MaterialScrollBehavior {
  const MouseTouchScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}

class GridExtentSlider extends ConsumerWidget {
  const GridExtentSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = context.t;
    final cfg = ref.watch(gagakuSettingsProvider);
    return MenuAnchor(
      menuChildren: <Widget>[
        Padding(
          padding: EdgeInsets.only(left: 10, top: 10),
          child: Text(tr.ui.gridSize),
        ),
        Slider(
          value: cfg.gridAlbumExtent.index.toDouble(),
          max: 3,
          divisions: 3,
          label: cfg.gridAlbumExtent.name.capitalize(),
          onChanged: (double value) {
            final c = cfg.copyWith(
              gridAlbumExtent: GridAlbumExtent.values.elementAt(value.toInt()),
            );

            ref.run((tsx) async {
              return tsx.get(gagakuSettingsProvider.notifier).save(c);
            });
          },
        ),
      ],
      builder: (_, MenuController controller, Widget? child) {
        return IconButton(
          tooltip: tr.ui.gridSize,
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          icon: const Icon(Icons.width_normal),
        );
      },
    );
  }
}

class GridAlbumImage extends StatelessWidget {
  const GridAlbumImage({
    super.key,
    required this.animation,
    required this.child,
  });

  final Animation<AlignmentGeometry> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(4.0)),
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          return DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: animation.value,
                colors: const [Colors.black87, Colors.transparent],
              ),
            ),
            child: child,
          );
        },
        child: child,
      ),
    );
  }
}

class GridAlbumTextBar extends StatelessWidget {
  const GridAlbumTextBar({
    super.key,
    this.leading,
    this.backgroundColor,
    required this.text,
  });

  final Widget? leading;
  final Color? backgroundColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      alignment: Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (leading != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: leading!,
            ),
          Expanded(
            child: Text(
              text,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class ScrollToTopFab extends StatelessWidget {
  const ScrollToTopFab({
    super.key,
    required this.controller,
    this.visibleCondition,
  });

  final ScrollController controller;
  final bool Function()? visibleCondition;

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        // While a scroll view is being swapped out (a tab or layout switch),
        // the controller can briefly have more than one position; the most
        // recently attached one is current.
        final position = controller.hasClients
            ? controller.positions.last
            : null;
        final visible =
            (visibleCondition?.call() ?? true) &&
            position != null &&
            position.hasPixels &&
            // A page that just fits can have a rounding error for a scroll range.
            position.pixels > precisionErrorTolerance;
        return AnimatedScale(
          scale: visible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: IgnorePointer(
            ignoring: !visible,
            child: FloatingActionButton.small(
              heroTag: null,
              tooltip: tr.ui.scrollToTop,
              onPressed: () => controller.animateTo(
                0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
              ),
              child: const Icon(Icons.vertical_align_top),
            ),
          ),
        );
      },
    );
  }
}

/// A pinned medium app bar for a scrolling page. Tapping the title scrolls
/// [controller] back to the top.
class PageSliverAppBar extends StatelessWidget {
  const PageSliverAppBar({
    super.key,
    required this.title,
    this.controller,
    this.leading = const BackButton(),
    this.actions,
  });

  final String title;
  final ScrollController? controller;

  /// Defaults to a back button. Pass null to show no leading widget.
  final Widget? leading;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar.medium(
      pinned: true,
      automaticallyImplyLeading: false,
      leading: leading,
      title: GestureDetector(
        onTap: () {
          final controller = this.controller;
          if (controller == null || !controller.hasClients) return;
          controller.animateTo(
            0.0,
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOutCirc,
          );
        },
        child: Text(title),
      ),
      actions: actions,
    );
  }
}

class MultiChildExpansionTile extends StatelessWidget {
  const MultiChildExpansionTile({
    super.key,
    required this.title,
    this.children = const <Widget>[],
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      expandedAlignment: Alignment.centerLeft,
      title: Text(title),
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Wrap(spacing: 4.0, runSpacing: 4.0, children: children),
        ),
      ],
    );
  }
}

class CountryFlag extends StatelessWidget {
  const CountryFlag({super.key, required this.flag, this.size = 18});

  final String flag;
  final double size;

  @override
  Widget build(BuildContext context) {
    final style = ThemeCache().getFlagTheme(size);
    return Text(flag, softWrap: false, style: style);
  }
}

class CountryFlagSpan extends TextSpan {
  CountryFlagSpan({required String flag, double size = 18})
    : super(text: flag, style: ThemeCache().getFlagTheme(size));
}

class ButtonChip extends StatelessWidget {
  const ButtonChip({
    super.key,
    this.icon,
    required this.text,
    this.style,
    this.color,
    this.onPressed,
  });

  final Widget? icon;
  final String text;
  final TextStyle? style;
  final Color? color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textStyle = TextStyle(color: theme.colorScheme.onTertiaryContainer)
        .merge(style);

    final bstyle = Styles.buttonStyle(
      backgroundColor: color ?? theme.colorScheme.tertiaryContainer,
      textStyle: theme.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.normal,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
    );

    return (icon != null)
        ? ElevatedButton.icon(
            style: bstyle,
            onPressed: onPressed,
            icon: icon!,
            label: Text(text, style: textStyle),
          )
        : ElevatedButton(
            style: bstyle,
            onPressed: onPressed,
            child: Text(text, style: textStyle),
          );
  }
}

class IconTextChip extends StatelessWidget {
  const IconTextChip({
    super.key,
    this.icon,
    required this.text,
    this.style,
    this.color,
    this.onPressed,
  });

  final Widget? icon;
  final String text;
  final TextStyle? style;
  final Color? color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textStyle = TextStyle(color: colorScheme.onTertiaryContainer)
        .merge(style);

    Widget child = Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 6.0),
      child: Text.rich(
        TextSpan(
          style: textStyle,
          children: [
            if (icon != null)
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.only(right: 4.0),
                  child: icon,
                ),
              ),
            TextSpan(text: text),
          ],
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );

    final borderRadius = const BorderRadius.all(Radius.circular(6.0));
    final backgroundColor = color ?? colorScheme.tertiaryContainer;

    Widget container = ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 24.0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          color: backgroundColor,
        ),
        child: child,
      ),
    );

    if (onPressed != null) {
      return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(onTap: onPressed, child: container),
      );
    }

    return container;
  }
}

class TriStateChip extends StatelessWidget {
  const TriStateChip({
    super.key,
    required this.label,
    this.labelStyle,
    this.labelPadding,
    required this.value,
    required this.onChanged,
    this.shape,
    this.clipBehavior = Clip.none,
    this.focusNode,
    this.autofocus = false,
    this.backgroundColor,
    this.padding,
    this.visualDensity,
    this.materialTapTargetSize,
    this.elevation,
    this.shadowColor,
    this.selectedColor,
    this.unselectedColor,
  }) : assert(onChanged != null),
       assert(elevation == null || elevation >= 0.0);

  final Widget label;
  final TextStyle? labelStyle;
  final EdgeInsetsGeometry? labelPadding;
  final OutlinedBorder? shape;
  final Clip clipBehavior;
  final FocusNode? focusNode;
  final bool autofocus;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final VisualDensity? visualDensity;
  final MaterialTapTargetSize? materialTapTargetSize;
  final double? elevation;
  final Color? shadowColor;

  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final Color? selectedColor;
  final Color? unselectedColor;

  void _onPressed() {
    switch (value) {
      case null:
        onChanged!(true);
        break;
      case true:
        onChanged!(false);
        break;
      case false:
        onChanged!(null);
        break;
    }
  }

  BorderSide? _getBorder(Set<WidgetState> states) {
    if (value == true && selectedColor != null) {
      return BorderSide(color: selectedColor!);
    }

    if (value == false && unselectedColor != null) {
      return BorderSide(color: unselectedColor!);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasMaterial(context));

    Widget? avatar;
    bool selected = false;

    switch (value) {
      case null:
        break;
      case true:
        selected = true;
        avatar = Icon(Icons.add, color: selectedColor);
        break;
      case false:
        avatar = Icon(Icons.remove, color: unselectedColor);
        selected = false;
        break;
    }

    return RawChip(
      avatar: avatar,
      label: label,
      onPressed: _onPressed,
      labelStyle: labelStyle,
      // selectedColor: selectedColor,
      side: WidgetStateBorderSide.resolveWith(_getBorder),
      shape: shape,
      clipBehavior: clipBehavior,
      focusNode: focusNode,
      autofocus: autofocus,
      padding: padding,
      visualDensity: visualDensity,
      labelPadding: labelPadding,
      isEnabled: true,
      selected: selected,
      backgroundColor: backgroundColor,
      materialTapTargetSize: materialTapTargetSize,
      elevation: elevation,
      shadowColor: shadowColor,
      showCheckmark: false,
    );
  }
}

class SettingTile extends StatelessWidget {
  const SettingTile({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
    );
  }
}

class MultiSelectChipSettingTile extends StatelessWidget {
  const MultiSelectChipSettingTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.chips,
    required this.builder,
  });

  final Widget title;
  final Widget? subtitle;
  final List<Widget> chips;
  final Widget Function(BuildContext) builder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    void showSheet() {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: theme.colorScheme.surface,
        builder: (context) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: 16.0,
                bottom: 32.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DefaultTextStyle(
                    style: theme.textTheme.titleLarge!,
                    child: title,
                  ),
                  const SizedBox(height: 16.0),
                  builder(context),
                ],
              ),
            ),
          );
        },
      );
    }

    return InkWell(
      onTap: showSheet,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DefaultTextStyle(style: theme.textTheme.bodyLarge!, child: title),
            if (subtitle != null) ...[
              const SizedBox(height: 2.0),
              DefaultTextStyle(
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                child: subtitle!,
              ),
            ],
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              runSpacing: -4.0,
              children: [
                ...chips,
                ActionChip(
                  label: const Icon(Icons.add, size: 18.0),
                  onPressed: showSheet,
                  shape: const StadiumBorder(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BottomSheetSettingTile extends StatelessWidget {
  const BottomSheetSettingTile({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.builder,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final Widget Function(BuildContext) builder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      title: title,
      subtitle: subtitle,
      trailing: trailing ?? const Icon(Icons.arrow_drop_down),
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          backgroundColor: theme.colorScheme.surface,
          builder: (context) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 16.0,
                  bottom: 32.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DefaultTextStyle(
                      style: theme.textTheme.titleLarge!,
                      child: title,
                    ),
                    const SizedBox(height: 16.0),
                    builder(context),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class ComplexSettingBlock extends StatelessWidget {
  const ComplexSettingBlock({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool screenSizeSmall = DeviceContext.screenWidthSmall(context);

    if (screenSizeSmall) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            DefaultTextStyle(
              style: Theme.of(context).textTheme.bodyLarge!,
              child: title,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4.0),
              DefaultTextStyle(
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                child: subtitle!,
              ),
            ],
            const SizedBox(height: 12.0),
            child,
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                DefaultTextStyle(
                  style: Theme.of(context).textTheme.bodyLarge!,
                  child: title,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4.0),
                  DefaultTextStyle(
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    child: subtitle!,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class MultiSelectMenuAnchor<T> extends StatelessWidget {
  const MultiSelectMenuAnchor({
    super.key,
    required this.items,
    required this.selected,
    required this.labelFor,
    required this.onChanged,
    required this.placeholder,
    this.trailingIconFor,
  });

  final Iterable<T> items;
  final Set<T> selected;
  final String Function(T) labelFor;
  final Widget? Function(T)? trailingIconFor;
  final void Function(Set<T>) onChanged;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: MenuAnchor(
        builder: (context, controller, child) => SizedBox(
          width: double.infinity,
          child: Material(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: const BorderRadius.all(Radius.circular(6.0)),
            child: InkWell(
              onTap: () {
                if (controller.isOpen) {
                  controller.close();
                } else {
                  controller.open();
                }
              },
              child: Padding(padding: const EdgeInsets.all(6.0), child: child),
            ),
          ),
        ),
        menuChildren: [
          for (final item in items)
            CheckboxMenuButton(
              closeOnActivate: false,
              trailingIcon: trailingIconFor?.call(item),
              value: selected.contains(item),
              onChanged: (bool? value) {
                if (value == true) {
                  onChanged({...selected}..add(item));
                } else {
                  onChanged({...selected}..remove(item));
                }
              },
              child: Text(labelFor(item)),
            ),
        ],
        child: Column(
          children: [
            Wrap(
              spacing: 2.0,
              runSpacing: 2.0,
              children: [
                if (selected.isEmpty) Text(placeholder),
                for (final item in selected)
                  ElevatedButton.icon(
                    onPressed: () => onChanged({...selected}..remove(item)),
                    icon: const Icon(Icons.close),
                    label: Text(labelFor(item)),
                  ),
              ],
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}

class TitleFlexBar extends StatelessWidget {
  const TitleFlexBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return FlexibleSpaceBar(
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          shadows: <Shadow>[
            Shadow(
              offset: Offset(1.5, 1.5),
              color: Color.fromARGB(255, 0, 0, 0),
            ),
          ],
        ),
      ),
      background: ColoredBox(
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
    );
  }
}

class ErrorList extends StatelessWidget {
  final Object error;
  final StackTrace stackTrace;
  final String message;

  const ErrorList({
    super.key,
    required this.error,
    required this.stackTrace,
    String? message,
  }) : message = message ?? "Build error";

  @override
  Widget build(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    Styles.showSnackBar(messenger, content: '$error');
    logger.e(message, error: error, stackTrace: stackTrace);

    return Center(
      child: ScrollConfiguration(
        behavior: const MouseTouchScrollBehavior(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [Text('$error'), Text(stackTrace.toString())],
        ),
      ),
    );
  }
}

/// Button label that swaps to a compact progress indicator while [loading],
/// keeping the button's size stable.
class ButtonProgressLabel extends StatelessWidget {
  const ButtonProgressLabel({
    super.key,
    required this.loading,
    required this.child,
  });

  final bool loading;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Visibility.maintain(visible: !loading, child: child),
        if (loading)
          SizedBox.square(
            dimension: 18.0,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              color: DefaultTextStyle.of(context).style.color,
            ),
          ),
      ],
    );
  }
}

/// Pinned sliver slot that shows a linear progress indicator while [loading].
/// The slot always reserves the indicator's height to avoid layout shifts.
class SliverLoadingIndicator extends StatelessWidget {
  const SliverLoadingIndicator({super.key, required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    return PinnedHeaderSliver(
      child: SizedBox(
        height: 4.0,
        child: loading ? const LinearProgressIndicator() : null,
      ),
    );
  }
}

class ListSpinner extends StatelessWidget {
  const ListSpinner({super.key, this.progress});

  final double? progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Center(child: LoadingIndicator(value: progress)),
    );
  }
}

typedef DataBuilder<T> = Widget Function(BuildContext context, T data);
typedef LoadingBuilder = Widget Function(BuildContext context, num? progress);
typedef ErrorWrapperBuilder = Widget Function(
  BuildContext context,
  Widget defaultChild,
  Object error,
  StackTrace stacktrace,
);
typedef ErrorBuilder = Widget Function(
  BuildContext context,
  Object error,
  StackTrace stacktrace,
);

class DataProviderWhenWidget<T> extends ConsumerWidget {
  const DataProviderWhenWidget({
    super.key,
    required this.provider,
    this.initialData,
    required this.builder,
    this.errorBuilder,
    this.loadingBuilder,
    this.loadingWidget,
  });

  final ProviderListenable<AsyncValue<T>> provider;
  final AsyncValue<T>? initialData;
  final DataBuilder<T> builder;
  final ErrorWrapperBuilder? errorBuilder;
  final Widget? loadingWidget;
  final LoadingBuilder? loadingBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataProvider = (initialData != null)
        ? initialData!
        : ref.watch(provider);

    switch (dataProvider) {
      case AsyncValue(:final error?, :final stackTrace?):
        final errorlist = ErrorList(
          error: error,
          stackTrace: stackTrace,
          message: "${provider.toString()} failed",
        );

        if (errorBuilder != null) {
          return errorBuilder!(context, errorlist, error, stackTrace);
        }

        return errorlist;
      // Explicitly showing the spinner here even if there is previous data
      // ignore: riverpod_lint/async_value_nullable_pattern
      case AsyncValue(value: final data?, isLoading: false):
        return builder(context, data);
      case AsyncValue(:final progress):
        if (loadingBuilder != null) {
          return loadingBuilder!(context, progress);
        }

        return loadingWidget ?? ListSpinner(progress: progress?.toDouble());
    }
  }
}

class SimpleFutureBuilder<T> extends HookWidget {
  final Future<T> Function() futureBuilder;
  final List<Object?> keys;
  final DataBuilder<T?> builder;
  final Widget Function(BuildContext)? loadingBuilder;
  final ErrorBuilder? errorBuilder;

  const SimpleFutureBuilder({
    super.key,
    required this.futureBuilder,
    this.keys = const <Object>[],
    required this.builder,
    this.loadingBuilder,
    this.errorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final results = useMemoized(futureBuilder, keys);
    final future = useFuture(results);

    if (future.hasError) {
      if (errorBuilder != null) {
        return errorBuilder!(context, future.error!, future.stackTrace!);
      }

      return const Center(child: Icon(Icons.error));
    }

    if (future.connectionState == ConnectionState.waiting || !future.hasData) {
      if (loadingBuilder != null) {
        return loadingBuilder!(context);
      }

      return const Center(child: LoadingIndicator());
    }

    return builder(context, future.data);
  }
}

abstract final class CommonTextStyles {
  static const defaultBold = TextStyle(fontWeight: FontWeight.bold);

  static const twelve = TextStyle(fontSize: 12);
  static const twelveBold = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );

  static const sixteen = TextStyle(fontSize: 16);
  static const sixteenBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const eighteen = TextStyle(fontSize: 18);
  static const eighteenBold = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const twenty = TextStyle(fontSize: 20);
  static const twentyBold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const twentyfour = TextStyle(fontSize: 24);
  static const twentyfourBold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
}

extension ExpressiveButtons on ThemeData {
  /// Opts every button type with a Material 3 Expressive style into it.
  ///
  /// Buttons then tighten their corners while pressed. An explicit
  /// [ButtonStyle.shape] disables that, so prefer [ButtonStyle.shapeVariant].
  ThemeData withExpressiveButtons() {
    const variant = StyleVariant.material3Expressive;
    return copyWith(
      textButtonTheme: const TextButtonThemeData(variant: variant),
      elevatedButtonTheme: const ElevatedButtonThemeData(variant: variant),
      filledButtonTheme: const FilledButtonThemeData(variant: variant),
      outlinedButtonTheme: const OutlinedButtonThemeData(variant: variant),
      iconButtonTheme: const IconButtonThemeData(variant: variant),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        variant: variant,
      ),
    );
  }
}

abstract final class Styles {
  /// Square-shaped icon button style.
  ///
  /// Toggle buttons (`isSelected` non-null) should pass
  /// [selectedForegroundColor]: an ambient [IconTheme] color (such as the one
  /// app bars provide) otherwise overrides the selected-state default color.
  static ButtonStyle squareIconButtonStyle({
    Color? backgroundColor,
    Color? selectedForegroundColor,
  }) {
    final style = IconButton.styleFrom(
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: EdgeInsets.zero,
      backgroundColor: backgroundColor,
      shapeVariant: ButtonShapeVariant.square,
    );

    if (selectedForegroundColor == null) {
      return style;
    }

    // Unselected states resolve to null and fall back to the theme/defaults.
    return style.copyWith(
      foregroundColor: WidgetStateProperty.fromMap({
        WidgetState.disabled: null,
        WidgetState.selected: selectedForegroundColor,
      }),
    );
  }

  static ButtonStyle buttonStyle({
    Color? backgroundColor,
    TextStyle? textStyle,
    EdgeInsetsGeometry? padding,
  }) => ElevatedButton.styleFrom(
    backgroundColor: backgroundColor,
    textStyle: textStyle,
    padding: padding,
    shapeVariant: ButtonShapeVariant.square,
  );

  static final coverArtGradientTween = Tween(
    begin: Alignment.center,
    end: Alignment.topCenter,
  );

  static void showSnackBar(
    ScaffoldMessengerState state, {
    required String content,
    Color color = Colors.red,
  }) {
    Future.delayed(
      Duration.zero,
      () => state
        ..removeCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(content), backgroundColor: color),
        ),
    );
  }

  static Future<void> tryLaunchUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(t.errors.failedLaunchUrl(url: uri.toString())),
          ),
        );
      }
    }
  }

  static final slideTween = Tween(
    begin: const Offset(0.0, 1.0),
    end: Offset.zero,
  ).chain(CurveTween(curve: Curves.ease));

  static Widget slideTransitionBuilder(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SlideTransition(position: animation.drive(slideTween), child: child);

  static Widget scaledSharedAxisTransitionBuilder(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SharedAxisTransition(
    animation: animation,
    secondaryAnimation: secondaryAnimation,
    transitionType: SharedAxisTransitionType.scaled,
    child: child,
  );

  static Widget horizontalSharedAxisTransitionBuilder(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SharedAxisTransition(
    animation: animation,
    secondaryAnimation: secondaryAnimation,
    transitionType: SharedAxisTransitionType.horizontal,
    child: child,
  );

  static Widget fadeThroughTransitionBuilder(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeThroughTransition(
    animation: animation,
    secondaryAnimation: secondaryAnimation,
    child: child,
  );
}

class SlideTransitionRouteBuilder<T> extends PageRouteBuilder<T> {
  SlideTransitionRouteBuilder({required super.pageBuilder})
    : super(transitionsBuilder: Styles.slideTransitionBuilder);
}

class PageTransitionRouteBuilder<T> extends PageRouteBuilder<T> {
  final PageTransitionsBuilder pageTransitionsBuilder;

  PageTransitionRouteBuilder({
    required super.pageBuilder,
    required this.pageTransitionsBuilder,
  });

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return pageTransitionsBuilder.buildTransitions(
      this,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}

class OverlayCloseButton extends StatelessWidget {
  const OverlayCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return CloseButton(
      style: IconButton.styleFrom(
        backgroundColor: colorScheme.inverseSurface,
        foregroundColor: colorScheme.onInverseSurface,
      ),
    );
  }
}

class TransparentOverlay<T> extends PageRoute<T> {
  TransparentOverlay({required this.builder}) : super();

  final WidgetBuilder builder;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 300);

  @override
  bool get opaque => false;

  @override
  bool get barrierDismissible => true;

  @override
  Color get barrierColor => Colors.black.withValues(alpha: 0.5);

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  bool canTransitionFrom(TransitionRoute<dynamic> previousRoute) => false;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(opacity: animation, child: child);
  }
}

class DialogPage extends Page<void> {
  const DialogPage({required this.child, super.key});

  final Widget child;

  @override
  Route<void> createRoute(BuildContext context) {
    return DialogRoute<void>(
      context: context,
      settings: this,
      builder: (BuildContext context) => child,
    );
  }
}
