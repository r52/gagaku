// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExtensionConfig _$ExtensionConfigFromJson(Map<String, dynamic> json) =>
    _ExtensionConfig(
      categoriesToUpdate:
          (json['categoriesToUpdate'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      preserveHistory: json['preserveHistory'] as bool? ?? true,
      pauseTrackerUpdates: json['pauseTrackerUpdates'] as bool? ?? false,
    );

Map<String, dynamic> _$ExtensionConfigToJson(_ExtensionConfig instance) =>
    <String, dynamic>{
      'categoriesToUpdate': instance.categoriesToUpdate,
      'preserveHistory': instance.preserveHistory,
      'pauseTrackerUpdates': instance.pauseTrackerUpdates,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WebConfig)
final webConfigProvider = WebConfigProvider._();

final class WebConfigProvider
    extends $NotifierProvider<WebConfig, ExtensionConfig> {
  WebConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'webConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$webConfigHash();

  @$internal
  @override
  WebConfig create() => WebConfig();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExtensionConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExtensionConfig>(value),
    );
  }
}

String _$webConfigHash() => r'f5debfc28b1864caa510820f2d008dca4f1630a0';

abstract class _$WebConfig extends $Notifier<ExtensionConfig> {
  ExtensionConfig build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ExtensionConfig, ExtensionConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ExtensionConfig, ExtensionConfig>,
              ExtensionConfig,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(extensionStateRepository)
final extensionStateRepositoryProvider = ExtensionStateRepositoryProvider._();

final class ExtensionStateRepositoryProvider
    extends
        $FunctionalProvider<
          ExtensionStateRepository,
          ExtensionStateRepository,
          ExtensionStateRepository
        >
    with $Provider<ExtensionStateRepository> {
  ExtensionStateRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'extensionStateRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$extensionStateRepositoryHash();

  @$internal
  @override
  $ProviderElement<ExtensionStateRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExtensionStateRepository create(Ref ref) {
    return extensionStateRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExtensionStateRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExtensionStateRepository>(value),
    );
  }
}

String _$extensionStateRepositoryHash() =>
    r'209d74ccc63096057a4adbe1cae35644e42f72ff';
