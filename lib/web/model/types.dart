// ignore_for_file: non_constant_identifier_names, invalid_annotation_target

import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gagaku/model/model.dart';
import 'package:gagaku/objectbox.g.dart';
import 'package:gagaku/util/freezed.dart';
import 'package:uuid/uuid.dart';

// Needed for builder
// ignore: unnecessary_import
import 'package:objectbox/objectbox.dart';

part 'types.freezed.dart';
part 'types.g.dart';

@Entity()
class ReadMarkersDB {
  @Id()
  int dbid;

  @Transient()
  Map<String, Set<String>> markers;

  String get dbMarkers =>
      json.encode(markers.map((key, value) => MapEntry(key, value.toList())));

  set dbMarkers(String value) {
    markers = (json.decode(value) as Map<String, dynamic>).map(
      (m, s) => MapEntry(m, Set<String>.from(s)),
    );
  }

  ReadMarkersDB({this.dbid = 0, Map<String, Set<String>>? markers})
    : markers = markers ?? {};

  /// Copies the marker sets too, so editing the copy leaves this one intact.
  ReadMarkersDB copyWith({int? dbid, Map<String, Set<String>>? markers}) {
    return ReadMarkersDB(
      dbid: dbid ?? this.dbid,
      markers:
          markers ??
          {
            for (final e in this.markers.entries) e.key: {...e.value},
          },
    );
  }
}

@Entity()
class WebFavoritesList {
  @Id()
  int dbid;

  @Unique()
  final String id;

  String name;

  int sortOrder;

  final list = ToMany<HistoryLink>();

  WebFavoritesList({
    this.dbid = 0,
    required this.id,
    required this.name,
    this.sortOrder = 0,
  });
  WebFavoritesList.name({this.dbid = 0, required this.name, this.sortOrder = 0})
    : id = const Uuid().v4();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WebFavoritesList &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, list);
}

@Freezed(unionKey: 'type')
sealed class WebSeriesRef with _$WebSeriesRef {
  const WebSeriesRef._();

  const factory WebSeriesRef.proxy({
    required String proxyId,
    required String seriesId,
  }) = ProxySeriesRef;

  const factory WebSeriesRef.extension({
    required String sourceId,
    required String mangaId,
  }) = ExtensionSeriesRef;

  factory WebSeriesRef.fromJson(Map<String, dynamic> json) =>
      _$WebSeriesRefFromJson(json);

  String get key => switch (this) {
    ProxySeriesRef(:final proxyId, :final seriesId) => '$proxyId/$seriesId',
    ExtensionSeriesRef(:final sourceId, :final mangaId) => '$sourceId/$mangaId',
  };

  String get sourceId => switch (this) {
    ProxySeriesRef(:final proxyId) => proxyId,
    ExtensionSeriesRef(:final sourceId) => sourceId,
  };

  String get location => switch (this) {
    ProxySeriesRef(:final seriesId) => seriesId,
    ExtensionSeriesRef(:final mangaId) => mangaId,
  };

  String get externalUrl => switch (this) {
    ProxySeriesRef(:final proxyId, :final seriesId) =>
      'https://cubari.moe/read/$proxyId/$seriesId/',
    ExtensionSeriesRef(:final sourceId, :final mangaId) => '$sourceId/$mangaId',
  };
}

@freezed
abstract class WebChapterRef with _$WebChapterRef {
  const WebChapterRef._();

  @JsonSerializable(explicitToJson: true)
  const factory WebChapterRef({
    required WebSeriesRef series,
    required String chapterId,
  }) = _WebChapterRef;

  factory WebChapterRef.fromJson(Map<String, dynamic> json) =>
      _$WebChapterRefFromJson(json);
}

@freezed
abstract class ResolvedWebLink with _$ResolvedWebLink {
  const ResolvedWebLink._();

  @JsonSerializable(explicitToJson: true)
  const factory ResolvedWebLink({
    required WebSeriesRef series,
    String? initialChapterId,
  }) = _ResolvedWebLink;

  factory ResolvedWebLink.fromJson(Map<String, dynamic> json) =>
      _$ResolvedWebLinkFromJson(json);

  WebChapterRef? get initialChapter => switch (initialChapterId) {
    final chapterId? => WebChapterRef(series: series, chapterId: chapterId),
    null => null,
  };
}

@freezed
abstract class UpdateFeedItem with _$UpdateFeedItem {
  const factory UpdateFeedItem({
    required HistoryLink link,
    required WebManga manga,
  }) = _UpdateFeedItem;

  factory UpdateFeedItem.fromJson(Map<String, dynamic> json) =>
      _$UpdateFeedItemFromJson(json);
}

@unfreezed
@JsonSerializable()
@Entity()
class HistoryLink with _$HistoryLink {
  HistoryLink({
    this.dbid = 0,
    required this.title,
    required this.url,
    this.cover,
    this.series,
    this.lastAccessed,
  });

  @JsonKey(includeFromJson: false, includeToJson: false)
  @Id()
  int dbid;

  String title;

  @Unique(onConflict: ConflictStrategy.fail)
  String url;

  String? cover;

  @Transient()
  @JsonKey(
    fromJson: _historySeriesFromJson,
    toJson: _historySeriesToJson,
    readValue: _readHistorySeries,
  )
  WebSeriesRef? series;

  @Property(type: PropertyType.date)
  DateTime? lastAccessed;

  @Backlink('list')
  final lists = ToMany<WebFavoritesList>();

  @JsonKey(includeFromJson: false, includeToJson: false)
  String? get dbHandle =>
      series == null ? null : json.encode(_HistorySeriesCodec.encode(series!));

  set dbHandle(String? value) {
    series = value == null
        ? null
        : _HistorySeriesCodec.decode(json.decode(value));
  }

  WebSeriesRef get requireSeries =>
      series ??
      (throw StateError('HistoryLink "$url" has no series reference'));

  void resolveDb({Store? store, bool copyParams = false}) {
    final actualStore = store ?? GagakuData().store;
    final linkBox = actualStore.box<HistoryLink>();

    if (dbid == 0) {
      final query = linkBox.query(HistoryLink_.url.equals(url)).build();
      final result = query.findUnique();
      query.close();

      if (result != null) {
        dbid = result.dbid;
        if (copyParams) {
          lastAccessed = result.lastAccessed;
        }
      }
    }
  }

  factory HistoryLink.fromJson(Map<String, dynamic> json) =>
      _$HistoryLinkFromJson(json);

  Map<String, Object?> toJson() => _$HistoryLinkToJson(this);

  factory HistoryLink.fromSeries({
    int dbid = 0,
    required String title,
    required WebSeriesRef series,
    String? url,
    String? cover,
    DateTime? lastAccessed,
  }) => HistoryLink(
    dbid: dbid,
    title: title,
    url: url ?? series.externalUrl,
    cover: cover,
    series: series,
    lastAccessed: lastAccessed,
  );

  factory HistoryLink.fromSearchReultItem(
    WebSourceInfo source,
    SearchResultItem item,
  ) => HistoryLink.fromSeries(
    title: item.title,
    cover: item.imageUrl,
    series: WebSeriesRef.extension(sourceId: source.id, mangaId: item.mangaId),
  );

  factory HistoryLink.fromDiscoverySectionItem(
    WebSourceInfo source,
    DiscoverSectionItem item,
  ) {
    return switch (item) {
      GenresCarouselItem() => throw UnsupportedError(
        'Unsupported section type',
      ),
      ChapterUpdatesCarouselItem() => HistoryLink.fromSeries(
        title: item.title,
        cover: item.imageUrl,
        series: WebSeriesRef.extension(
          sourceId: source.id,
          mangaId: item.mangaId,
        ),
      ),
      ProminentCarouselItem() => HistoryLink.fromSeries(
        title: item.title,
        cover: item.imageUrl,
        series: WebSeriesRef.extension(
          sourceId: source.id,
          mangaId: item.mangaId,
        ),
      ),
      SimpleCarouselItem() => HistoryLink.fromSeries(
        title: item.title,
        cover: item.imageUrl,
        series: WebSeriesRef.extension(
          sourceId: source.id,
          mangaId: item.mangaId,
        ),
      ),
      FeaturedCarouselItem() => HistoryLink.fromSeries(
        title: item.title,
        cover: item.imageUrl,
        series: WebSeriesRef.extension(
          sourceId: source.id,
          mangaId: item.mangaId,
        ),
      ),
    };
  }

  bool isExact(HistoryLink other) {
    return this == other &&
        title == other.title &&
        cover == other.cover &&
        series == other.series;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HistoryLink &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url);

  static int lastAccessCompare(HistoryLink a, HistoryLink b) {
    if (a.lastAccessed == null && b.lastAccessed == null) {
      return 0;
    }

    if (a.lastAccessed == null) {
      return -1;
    }

    if (b.lastAccessed == null) {
      return 1;
    }

    return a.lastAccessed!.compareTo(b.lastAccessed!);
  }
}

Object? _readHistorySeries(Map<dynamic, dynamic> json, String key) =>
    json[key] ?? json['handle'];

WebSeriesRef? _historySeriesFromJson(Object? value) =>
    value == null ? null : _HistorySeriesCodec.decode(value);

Object? _historySeriesToJson(WebSeriesRef? value) =>
    value == null ? null : _HistorySeriesCodec.encode(value);

abstract final class _HistorySeriesCodec {
  static const version = 2;

  static Map<String, Object?> encode(WebSeriesRef series) => {
    'version': version,
    'series': series.toJson(),
  };

  static WebSeriesRef decode(Object? value) {
    if (value is! Map) {
      throw const FormatException('Invalid persisted web series reference');
    }

    final data = Map<String, dynamic>.from(value);
    if (data['version'] == version) {
      final series = data['series'];
      if (series is! Map) {
        throw const FormatException('Missing persisted web series reference');
      }
      return WebSeriesRef.fromJson(Map<String, dynamic>.from(series));
    }

    if (data.containsKey('sourceId') && data.containsKey('location')) {
      return _legacySeriesFromJson(data);
    }

    return WebSeriesRef.fromJson(data);
  }

  static WebSeriesRef _legacySeriesFromJson(Map<String, dynamic> data) {
    final type = data['type'];
    final sourceId = data['sourceId'];
    final location = data['location'];

    if (sourceId is! String || location is! String) {
      throw const FormatException('Invalid legacy web source reference');
    }

    return switch (type) {
      'proxy' => WebSeriesRef.proxy(proxyId: sourceId, seriesId: location),
      'source' => WebSeriesRef.extension(sourceId: sourceId, mangaId: location),
      _ => throw FormatException('Unknown legacy web source type: $type'),
    };
  }
}

class CubariChapterListConverter
    implements JsonConverter<List<CubariChapterEntry>, dynamic> {
  const CubariChapterListConverter();

  @override
  List<CubariChapterEntry> fromJson(dynamic chapters) {
    if (chapters is Map) {
      final map = (chapters as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, CubariChapter.fromJson(e as Map<String, dynamic>)),
      );

      final chapterlist = map.entries
          .map((e) => CubariChapterEntry.fromEntry(e))
          .toList();
      chapterlist.sort((a, b) => compareNatural(b.name, a.name));

      return chapterlist;
    }

    if (chapters is List) {
      final chapterlist = (chapters)
          .map((c) => CubariChapterEntry.fromJson(c))
          .toList();

      chapterlist.sort((a, b) => compareNatural(b.name, a.name));
      return chapterlist;
    }

    throw UnsupportedError("Unknown web chapter format");
  }

  @override
  dynamic toJson(List<CubariChapterEntry> chapters) {
    return chapters.map((c) => c.toJson()).toList();
  }
}

@freezed
abstract class CubariChapterEntry with _$CubariChapterEntry {
  const CubariChapterEntry._();

  const factory CubariChapterEntry({
    required String name,
    required CubariChapter chapter,
  }) = _CubariChapterEntry;

  factory CubariChapterEntry.fromJson(Map<String, dynamic> json) =>
      _$CubariChapterEntryFromJson(json);

  factory CubariChapterEntry.fromEntry(MapEntry<String, CubariChapter> entry) =>
      CubariChapterEntry(name: entry.key, chapter: entry.value);
}

@freezed
sealed class WebChapterItem with _$WebChapterItem {
  const WebChapterItem._();

  const factory WebChapterItem.cubari(CubariChapterEntry entry) =
      WebChapterItemCubari;
  const factory WebChapterItem.extension(Chapter chapter) =
      WebChapterItemExtension;

  DateTime? get date => switch (this) {
    WebChapterItemCubari(:final entry) =>
      entry.chapter.lastUpdated ?? entry.chapter.releaseDate,
    WebChapterItemExtension(:final chapter) => chapter.publishDate,
  };

  String get readMarkerKey => switch (this) {
    WebChapterItemCubari(:final entry) => entry.name,
    WebChapterItemExtension(:final chapter) => chapter.chapterId,
  };

  String? get legacyReadMarkerKey => switch (this) {
    WebChapterItemCubari() => null,
    WebChapterItemExtension(:final chapter) => chapter.chapNum.toString(),
  };

  String get groupingKey => switch (this) {
    WebChapterItemCubari(:final entry) => entry.name,
    WebChapterItemExtension(:final chapter) =>
      chapter.sourceManga.mangaInfo.contentType == MangaContentType.novel
          ? (chapter.volume ??
                    chapter.sortingIndex ??
                    chapter.title ??
                    chapter.chapterId)
                .toString()
          : chapter.chapNum.toString(),
  };

  String get title => switch (this) {
    WebChapterItemCubari(:final entry) =>
      (entry.chapter.title?.isNotEmpty == true &&
              entry.chapter.title != entry.name)
          ? '${entry.name}: ${entry.chapter.title}'
          : entry.name,
    WebChapterItemExtension(:final chapter)
        when chapter.sourceManga.mangaInfo.contentType ==
            MangaContentType.novel =>
      chapter.title?.isNotEmpty == true
          ? chapter.title!
          : (chapter.volume ?? chapter.chapNum).toString(),
    WebChapterItemExtension(:final chapter) =>
      (chapter.title?.isNotEmpty == true &&
              chapter.title != chapter.chapNum.toString())
          ? '${chapter.chapNum}: ${chapter.title}'
          : chapter.chapNum.toString(),
  };
}

@Freezed(unionKey: 'source_type')
sealed class WebManga with _$WebManga {
  const WebManga._();

  @JsonSerializable(explicitToJson: true)
  const factory WebManga.cubari({
    required String title,
    required String description,
    required String artist,
    required String author,
    required String cover,
    Map<String, String>? groups,
    @JsonKey(name: 'chapters')
    @CubariChapterListConverter()
    required List<CubariChapterEntry> cubariChapters,
  }) = WebMangaCubari;

  @JsonSerializable(explicitToJson: true)
  const factory WebManga.extension({
    required SourceManga data,
    required List<Chapter> chaptersList,
  }) = WebMangaExtension;

  factory WebManga.fromJson(Map<String, dynamic> json) =>
      _$WebMangaFromJson(json);

  String get title => switch (this) {
    WebMangaCubari(:final title) => title,
    WebMangaExtension(:final data) => data.mangaInfo.primaryTitle,
  };

  String get cover => switch (this) {
    WebMangaCubari(:final cover) => cover,
    WebMangaExtension(:final data) => data.mangaInfo.thumbnailUrl,
  };

  bool get isWebtoon => switch (this) {
    WebMangaCubari() => false,
    WebMangaExtension(:final data) => data.mangaInfo.isWebtoon ?? false,
  };

  List<String> get artworkUrls => switch (this) {
    WebMangaCubari() => const [],
    WebMangaExtension(:final data) => data.mangaInfo.artworkUrls ?? const [],
  };

  String get author => switch (this) {
    WebMangaCubari(:final author) => author,
    WebMangaExtension(:final data) => data.mangaInfo.author ?? '',
  };

  String get artist => switch (this) {
    WebMangaCubari(:final artist) => artist,
    WebMangaExtension(:final data) => data.mangaInfo.artist ?? '',
  };

  String get description => switch (this) {
    WebMangaCubari(:final description) => description,
    WebMangaExtension(:final data) => data.mangaInfo.synopsis,
  };

  Map<String, String>? get groups => switch (this) {
    WebMangaCubari(:final groups) => groups,
    WebMangaExtension() => null,
  };

  Iterable<String> readMarkerKeysFor(WebChapterItem chapter) sync* {
    yield chapter.readMarkerKey;

    final legacyKey = chapter.legacyReadMarkerKey;
    if (legacyKey == null || legacyKey == chapter.readMarkerKey) {
      return;
    }

    if (_legacyReadMarkerKeyCounts[legacyKey] == 1) {
      yield legacyKey;
    }
  }

  bool hasReadMarker(
    ReadMarkersDB db,
    String mangaKey,
    WebChapterItem chapter,
  ) {
    final readChapters = db.markers[mangaKey];
    if (readChapters == null) {
      return false;
    }

    return readMarkerKeysFor(chapter).any(readChapters.contains);
  }

  bool hasAllReadMarkers(ReadMarkersDB db, String mangaKey) {
    final readChapters = db.markers[mangaKey];
    if (readChapters == null) {
      return false;
    }

    return chapters.every(
      (chapter) => readMarkerKeysFor(chapter).any(readChapters.contains),
    );
  }

  Iterable<String> get readMarkerKeys =>
      chapters.map((chapter) => chapter.readMarkerKey);

  Iterable<String> get removableReadMarkerKeys =>
      chapters.expand(readMarkerKeysFor);

  Map<String, int> get _legacyReadMarkerKeyCounts => switch (this) {
    WebMangaCubari() => const {},
    WebMangaExtension(:final chaptersList) => chaptersList.fold(
      <String, int>{},
      (counts, chapter) {
        final key = chapter.chapNum.toString();
        counts[key] = (counts[key] ?? 0) + 1;
        return counts;
      },
    ),
  };

  /// Get chapters as a unified list interface
  List<WebChapterItem> get chapters => switch (this) {
    WebMangaCubari(:final cubariChapters) =>
      cubariChapters.map((c) => WebChapterItem.cubari(c)).toList(),
    WebMangaExtension(:final chaptersList) =>
      chaptersList.map((c) => WebChapterItem.extension(c)).toList(),
  };

  /// Retrieve a specific chapter by identifier
  WebChapterItem? getChapter(String id) {
    switch (this) {
      case WebMangaCubari(:final cubariChapters):
        final match = cubariChapters.firstWhereOrNull((c) => c.name == id);
        return match != null ? WebChapterItem.cubari(match) : null;
      case WebMangaExtension(:final chaptersList):
        final match = chaptersList.firstWhereOrNull((c) => c.chapterId == id);
        return match != null ? WebChapterItem.extension(match) : null;
    }
  }

  static int compareExtensionChaptersDescending(Chapter a, Chapter b) {
    final sortingIndexCompare = _compareNullableNumDescending(
      a.sortingIndex,
      b.sortingIndex,
    );
    if (sortingIndexCompare != 0) {
      return sortingIndexCompare;
    }

    final volumeCompare = _compareNullableNumDescending(a.volume, b.volume);
    if (volumeCompare != 0) {
      return volumeCompare;
    }

    final chapterCompare = _compareNullableNumDescending(a.chapNum, b.chapNum);
    if (chapterCompare != 0) {
      return chapterCompare;
    }

    return compareNatural(b.chapterId, a.chapterId);
  }

  static int _compareNullableNumDescending(num? a, num? b) {
    return switch ((a, b)) {
      (final num left, final num right) => right.compareTo(left),
      (final num _, null) => -1,
      (null, final num _) => 1,
      _ => 0,
    };
  }
}

@freezed
abstract class CubariChapter with _$CubariChapter {
  const CubariChapter._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory CubariChapter({
    String? title,
    String? volume,
    @EpochTimestampSerializer() DateTime? lastUpdated,
    @MappedEpochTimestampSerializer() DateTime? releaseDate,
    required Map<String, dynamic> groups,
  }) = _CubariChapter;

  factory CubariChapter.fromJson(Map<String, dynamic> json) =>
      _$CubariChapterFromJson(json);
}

@freezed
abstract class ImgurPage with _$ImgurPage {
  const factory ImgurPage({required String description, required String src}) =
      _ImgurPage;

  factory ImgurPage.fromJson(Map<String, dynamic> json) =>
      _$ImgurPageFromJson(json);
}

@unfreezed
@JsonSerializable()
@Entity()
class WebSourceInfo with _$WebSourceInfo {
  WebSourceInfo({
    this.dbid = 0,
    required this.id,
    required this.name,
    required this.repo,
    this.baseUrl,
    this.version = SupportedVersion.v0_9,
    required this.icon,
    this.capabilities = const [SourceIntents.mangaChapters],
  });

  @JsonKey(includeFromJson: false, includeToJson: false)
  @Id()
  int dbid;

  @Unique(onConflict: ConflictStrategy.replace)
  final String id;

  final String name;

  final String repo;

  final String? baseUrl;

  @Transient()
  SupportedVersion version;

  final String icon;

  @SourceIntentParser()
  @Transient()
  List<SourceIntents> capabilities;

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get dbVersion => version.name;

  set dbVersion(String value) {
    version = SupportedVersion.values.byName(value);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  List<int> get dbCapabilities => capabilities.map((e) => e.flag).toList();

  set dbCapabilities(List<int> value) {
    capabilities = value
        .map(
          (intent) => SourceIntents.values.firstWhere((e) => e.flag == intent),
        )
        .toList();
  }

  factory WebSourceInfo.fromJson(Map<String, dynamic> json) =>
      _$WebSourceInfoFromJson(json);

  Map<String, Object?> toJson() => _$WebSourceInfoToJson(this);

  bool hasCapability(SourceIntents intent) {
    return capabilities.contains(intent);
  }

  /// A progress tracker rather than a reading source.
  @Transient()
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isTracker =>
      hasCapability(SourceIntents.mangaProgress) &&
      !hasCapability(SourceIntents.mangaChapters);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WebSourceInfo &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.repo, repo) || other.repo == repo) &&
            (identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            const DeepCollectionEquality().equals(
              other.capabilities,
              capabilities,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    repo,
    baseUrl,
    version,
    icon,
    const DeepCollectionEquality().hash(capabilities),
  );
}

enum SupportedVersion {
  v0_9('1.0.0');

  final String version;
  const SupportedVersion(this.version);
}

///////////////////////////////////////////////////////////////////// PB types

enum SourceIntents {
  mangaChapters(1 << 0),
  mangaProgress(1 << 1),
  discoverSections(1 << 2),
  collectionManagement(1 << 3),
  cloudflareBypassRequired(1 << 4),
  settingsUI(1 << 5),
  mangaSearch(1 << 6);

  final int flag;
  const SourceIntents(this.flag);
}

class SourceIntentParser implements JsonConverter<SourceIntents, dynamic> {
  const SourceIntentParser();

  @override
  SourceIntents fromJson(dynamic intent) =>
      SourceIntents.values.firstWhere((e) => e.flag == intent);

  @override
  dynamic toJson(SourceIntents intent) => intent.flag;
}

class SourceIntentOrListParser
    implements JsonConverter<List<SourceIntents>, dynamic> {
  const SourceIntentOrListParser();

  @override
  List<SourceIntents> fromJson(dynamic intents) {
    List<int> values;
    if (intents is int) {
      values = [intents];
    } else if (intents is List) {
      values = intents.whereType<int>().toList();
    } else {
      throw UnsupportedError('Unsupported intent type');
    }

    final Set<SourceIntents> result = {};
    for (final val in values) {
      for (final intent in SourceIntents.values) {
        if ((val & intent.flag) == intent.flag) {
          result.add(intent);
        }
      }
    }
    return result.toList();
  }

  @override
  dynamic toJson(List<SourceIntents> intents) =>
      intents.map((e) => e.flag).toList();
}

@freezed
abstract class SourceBadge with _$SourceBadge {
  const factory SourceBadge({
    required String label,
    required String textColor,
    required String backgroundColor,
  }) = _SourceBadge;

  factory SourceBadge.fromJson(Map<String, dynamic> json) =>
      _$SourceBadgeFromJson(json);
}

@freezed
abstract class SourceDeveloper with _$SourceDeveloper {
  const factory SourceDeveloper({
    required String name,
    String? website,
    String? github,
  }) = _SourceDeveloper;

  factory SourceDeveloper.fromJson(Map<String, dynamic> json) =>
      _$SourceDeveloperFromJson(json);
}

@freezed
sealed class SourceVersion with _$SourceVersion {
  const factory SourceVersion.zero_nine({
    required String id,
    required String name,
    required String description,
    required String version,
    required String icon,
    String? language,
    @ContentRatingParser() required ContentRating contentRating,
    required List<SourceBadge> badges,
    required List<SourceDeveloper> developers,
    @SourceIntentOrListParser() required List<SourceIntents> capabilities,
  }) = SourceVersion09;

  factory SourceVersion.fromJson(Map<String, dynamic> json) =>
      _$SourceVersionFromJson(json);
}

extension SourceVersionMetadata on SourceVersion {
  String getDescription() {
    return switch (this) {
      SourceVersion09(:final description) => description,
    };
  }

  String getAuthor() {
    return switch (this) {
      SourceVersion09(:final developers) => developers.first.name,
    };
  }

  List<SourceBadge> getBadges() {
    return switch (this) {
      SourceVersion09(:final badges) => badges,
    };
  }

  List<SourceIntents> getCapabilities() {
    return switch (this) {
      SourceVersion09(:final capabilities) => capabilities,
    };
  }

  String getIconPath() {
    return switch (this) {
      SourceVersion09() => '$id/static/$icon',
    };
  }

  String? getBaseUrl() {
    final hosts = GagakuData().knownHosts;

    if (hosts.containsKey(id)) {
      return hosts[id];
    }

    // Best guess

    RegExp exp = RegExp(r'((https:\/\/)?\w+\.\w+)');

    String? result = switch (this) {
      SourceVersion09(:final description) => exp.firstMatch(description)?[0],
    };

    if (result != null && !result.startsWith('https://')) {
      result = 'https://$result';
    }

    return result;
  }
}

@freezed
abstract class BuiltWith with _$BuiltWith {
  const factory BuiltWith({required String toolchain, required String types}) =
      _BuiltWith;

  factory BuiltWith.fromJson(Map<String, dynamic> json) =>
      _$BuiltWithFromJson(json);
}

@freezed
abstract class RepositoryDescription with _$RepositoryDescription {
  const factory RepositoryDescription({
    required String name,
    String? description,
  }) = _RepositoryDescription;

  factory RepositoryDescription.fromJson(Map<String, dynamic> json) =>
      _$RepositoryDescriptionFromJson(json);
}

@freezed
abstract class Versioning with _$Versioning {
  const factory Versioning({
    required String buildTime,
    required List<dynamic> sources,
    required BuiltWith builtWith,
    RepositoryDescription? repository,
  }) = _Versioning;

  factory Versioning.fromJson(Map<String, dynamic> json) =>
      _$VersioningFromJson(json);
}

@freezed
@JsonSerializable()
@Entity()
class RepoInfo with _$RepoInfo {
  RepoInfo({this.dbid = 0, required this.name, required this.url});

  @JsonKey(includeFromJson: false, includeToJson: false)
  @Id()
  int dbid;

  final String name;

  @Unique(onConflict: ConflictStrategy.replace)
  final String url;

  factory RepoInfo.fromJson(Map<String, dynamic> json) =>
      _$RepoInfoFromJson(json);

  Map<String, dynamic> toJson() => _$RepoInfoToJson(this);
}

@freezed
@JsonSerializable()
class RepoData with _$RepoData implements RepoInfo {
  RepoData({
    this.dbid = 0,
    required this.name,
    required this.url,
    required this.version,
  });

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  int dbid;
  @override
  final String name;
  @override
  final String url;
  final SupportedVersion version;

  factory RepoData.fromInfo(RepoInfo info, SupportedVersion version) =>
      RepoData(name: info.name, url: info.url, version: version);

  factory RepoData.fromJson(Map<String, dynamic> json) =>
      _$RepoDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RepoDataToJson(this);
}

@Freezed(unionKey: 'type')
abstract class OAuthResponseType with _$OAuthResponseType {
  const factory OAuthResponseType.token() = OAuthTokenResponse;

  const factory OAuthResponseType.code({required String tokenEndpoint}) =
      OAuthCodeResponse;

  const factory OAuthResponseType.pkce({
    required String tokenEndpoint,
    required num pkceCodeLength,
    required String pkceCodeMethod,
    required bool formEncodeGrant,
  }) = OAuthPKCEResponse;

  factory OAuthResponseType.fromJson(Map<String, dynamic> json) =>
      _$OAuthResponseTypeFromJson(json);
}

////////////////////// 0.9

class ContentRatingParser implements JsonConverter<ContentRating, dynamic> {
  const ContentRatingParser();

  @override
  ContentRating fromJson(dynamic rating) => rating == 'SAFE'
      ? ContentRating.EVERYONE
      : ContentRating.values.byName(rating);

  @override
  dynamic toJson(ContentRating rating) =>
      rating == ContentRating.EVERYONE ? 'SAFE' : rating.name;
}

class NullableContentRatingParser
    implements JsonConverter<ContentRating?, dynamic> {
  const NullableContentRatingParser();

  @override
  ContentRating? fromJson(dynamic rating) =>
      rating != null ? const ContentRatingParser().fromJson(rating) : null;

  @override
  dynamic toJson(ContentRating? rating) =>
      rating != null ? const ContentRatingParser().toJson(rating) : null;
}

// ignore: constant_identifier_names
enum ContentRating { EVERYONE, MATURE, ADULT }

@freezed
abstract class SortingOption with _$SortingOption {
  const factory SortingOption({required String id, required String label}) =
      _SortingOption;

  factory SortingOption.fromJson(Map<String, dynamic> json) =>
      _$SortingOptionFromJson(json);
}

@freezed
abstract class SearchQuery with _$SearchQuery {
  const SearchQuery._();

  const factory SearchQuery({required String title, dynamic metadata}) =
      _SearchQuery;

  factory SearchQuery.fromJson(Map<String, dynamic> json) =>
      _$SearchQueryFromJson(json);

  bool get isEmpty => title.isEmpty && metadata == null;
}

@freezed
abstract class SearchResultItem with _$SearchResultItem {
  const factory SearchResultItem({
    required String mangaId,
    required String title,
    String? subtitle,
    required String imageUrl,
    dynamic metadata,
  }) = _SearchResultItem;

  factory SearchResultItem.fromJson(Map<String, dynamic> json) =>
      _$SearchResultItemFromJson(json);
}

@Freezed(genericArgumentFactories: true)
abstract class PagedResults<T> with _$PagedResults<T> {
  factory PagedResults({required List<T> items, dynamic metadata}) =
      _PagedResults<T>;

  factory PagedResults.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PagedResultsFromJson<T>(json, fromJsonT);
}

@freezed
abstract class SourceManga with _$SourceManga {
  const factory SourceManga({
    required String mangaId,
    required MangaInfo mangaInfo,
  }) = _SourceManga;

  factory SourceManga.fromJson(Map<String, dynamic> json) =>
      _$SourceMangaFromJson(json);
}

@freezed
abstract class MangaInfo with _$MangaInfo {
  const factory MangaInfo({
    required String thumbnailUrl,
    required String synopsis,
    required String primaryTitle,
    required List<String> secondaryTitles,
    @ContentRatingParser() required ContentRating contentRating,
    MangaContentType? contentType,

    /// The reader opens the title as a vertical long strip.
    bool? isWebtoon,
    String? status,
    String? artist,
    String? author,
    String? bannerUrl,
    num? rating,
    List<TagSection>? tagGroups,
    List<String>? artworkUrls,
    Map<String, String>? additionalInfo,

    /// Extra title-page sections, in order.
    List<MangaInfoExtra>? extras,
    String? shareUrl,
  }) = _MangaInfo;

  factory MangaInfo.fromJson(Map<String, dynamic> json) =>
      _$MangaInfoFromJson(json);
}

enum MangaContentType { comic, novel }

@Freezed(unionKey: 'type', fallbackUnion: 'unsupported')
sealed class MangaInfoExtra with _$MangaInfoExtra {
  /// Other titles from the same extension, such as sequels.
  const factory MangaInfoExtra.relation({
    required String id,
    required String title,
    required List<MangaInfoRelationItem> items,
  }) = MangaInfoRelationSection;

  /// People such as staff or characters. Tapping an item searches with the
  /// advanced search form's input row [id] set to the item's id.
  const factory MangaInfoExtra.staff({
    required String id,
    required String title,
    required List<MangaInfoStaffItem> items,
  }) = MangaInfoStaffSection;

  /// A section type this host does not know yet.
  const factory MangaInfoExtra.unsupported() = MangaInfoUnsupportedExtra;

  factory MangaInfoExtra.fromJson(Map<String, dynamic> json) =>
      _$MangaInfoExtraFromJson(json);
}

@freezed
abstract class MangaInfoRelationItem with _$MangaInfoRelationItem {
  const factory MangaInfoRelationItem({
    /// The related title's mangaId.
    required String id,
    required String imageUrl,
    required String title,
    String? subtitle,
  }) = _MangaInfoRelationItem;

  factory MangaInfoRelationItem.fromJson(Map<String, dynamic> json) =>
      _$MangaInfoRelationItemFromJson(json);
}

@freezed
abstract class MangaInfoStaffItem with _$MangaInfoStaffItem {
  const factory MangaInfoStaffItem({
    /// The value the section's search filter is set to when tapped.
    required String id,
    required MangaInfoPerson staff,
    MangaInfoPerson? character,
  }) = _MangaInfoStaffItem;

  factory MangaInfoStaffItem.fromJson(Map<String, dynamic> json) =>
      _$MangaInfoStaffItemFromJson(json);
}

@freezed
abstract class MangaInfoPerson with _$MangaInfoPerson {
  const factory MangaInfoPerson({
    required String imageUrl,
    required String title,
    String? subtitle,
  }) = _MangaInfoPerson;

  factory MangaInfoPerson.fromJson(Map<String, dynamic> json) =>
      _$MangaInfoPersonFromJson(json);
}

@freezed
abstract class TagSection with _$TagSection {
  const factory TagSection({
    required String id,
    required String title,
    required List<Tag> tags,
  }) = _TagSection;

  factory TagSection.fromJson(Map<String, dynamic> json) =>
      _$TagSectionFromJson(json);
}

@freezed
abstract class Tag with _$Tag {
  const factory Tag({required String id, required String title}) = _Tag;

  factory Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);
}

@freezed
abstract class Chapter with _$Chapter {
  const factory Chapter({
    required String chapterId,
    required SourceManga sourceManga,
    required String langCode,
    required num chapNum,
    String? title,
    String? version,
    num? volume,
    Map<String, String>? additionalInfo,
    @NullableTimestampSerializer() DateTime? publishDate,
    @NullableTimestampSerializer() DateTime? creationDate,
    num? sortingIndex,
  }) = _Chapter;

  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}

/// A tracker's view of reading progress. [sourceManga] is the tracker's own
/// entry, not the reading source's.
@freezed
abstract class MangaProgress with _$MangaProgress {
  const factory MangaProgress({
    required SourceManga sourceManga,
    required Chapter lastReadChapter,
    @NullableTimestampSerializer() DateTime? lastReadTime,
    num? userRating,
  }) = _MangaProgress;

  factory MangaProgress.fromJson(Map<String, dynamic> json) =>
      _$MangaProgressFromJson(json);
}

/// A chapter read reported to a tracker. [sourceManga] is the tracker's
/// entry; the `chapter*` fields describe the reading source.
@freezed
abstract class TrackedMangaChapterReadAction
    with _$TrackedMangaChapterReadAction {
  const factory TrackedMangaChapterReadAction({
    required String id,
    required SourceManga sourceManga,
    Chapter? readChapter,
    required String chapterId,
    required String chapterSourceId,
    required String chapterMangaId,
    required num chapterNum,
    num? chapterVolume,
    @TimestampSerializer() required DateTime creationDate,
    required int errorCount,
    @NullableTimestampSerializer() DateTime? lastErrorDate,
  }) = _TrackedMangaChapterReadAction;

  factory TrackedMangaChapterReadAction.fromJson(Map<String, dynamic> json) =>
      _$TrackedMangaChapterReadActionFromJson(json);
}

/// Action ids absent from both lists were not attempted.
@freezed
abstract class ChapterReadActionQueueProcessingResult
    with _$ChapterReadActionQueueProcessingResult {
  const factory ChapterReadActionQueueProcessingResult({
    @Default([]) List<String> successfulItems,
    @Default([]) List<String> failedItems,
  }) = _ChapterReadActionQueueProcessingResult;

  factory ChapterReadActionQueueProcessingResult.fromJson(
    Map<String, dynamic> json,
  ) => _$ChapterReadActionQueueProcessingResultFromJson(json);
}

@freezed
abstract class ManagedCollection with _$ManagedCollection {
  const factory ManagedCollection({
    required String id,
    required String title,

    /// Collections sharing a group are mutually exclusive: a title is in at
    /// most one of them, and an add/move into one removes it from the others.
    String? exclusiveGroup,
  }) = _ManagedCollection;

  factory ManagedCollection.fromJson(Map<String, dynamic> json) =>
      _$ManagedCollectionFromJson(json);
}

@freezed
abstract class ManagedCollectionItems with _$ManagedCollectionItems {
  const factory ManagedCollectionItems({
    required String collectionId,
    @Default([]) List<SourceManga> items,
  }) = _ManagedCollectionItems;

  factory ManagedCollectionItems.fromJson(Map<String, dynamic> json) =>
      _$ManagedCollectionItemsFromJson(json);
}

@Freezed(unionKey: 'type')
sealed class ManagedCollectionChange with _$ManagedCollectionChange {
  const factory ManagedCollectionChange.add({
    required String id,
    required ManagedCollection to,
    required SourceManga sourceManga,
  }) = ManagedCollectionAdd;

  const factory ManagedCollectionChange.remove({
    required String id,
    required ManagedCollection from,
    required SourceManga sourceManga,
  }) = ManagedCollectionRemove;

  const factory ManagedCollectionChange.move({
    required String id,
    required ManagedCollection from,
    required ManagedCollection to,
    required SourceManga sourceManga,
  }) = ManagedCollectionMove;

  factory ManagedCollectionChange.fromJson(Map<String, dynamic> json) =>
      _$ManagedCollectionChangeFromJson(json);
}

@freezed
abstract class ManagedCollectionChangeFailure
    with _$ManagedCollectionChangeFailure {
  const factory ManagedCollectionChangeFailure({
    /// The [ManagedCollectionChange.id] of the change that failed.
    required String changeId,
    @Default('') String reason,
  }) = _ManagedCollectionChangeFailure;

  factory ManagedCollectionChangeFailure.fromJson(Map<String, dynamic> json) =>
      _$ManagedCollectionChangeFailureFromJson(json);
}

@freezed
abstract class PaperbackRequest with _$PaperbackRequest {
  const factory PaperbackRequest({
    required String url,
    required String method,
    Map<String, String>? headers,
    dynamic body,
    Map<String, String>? cookies,
  }) = _PaperbackRequest;

  factory PaperbackRequest.fromJson(Map<String, dynamic> json) =>
      _$PaperbackRequestFromJson(json);
}

enum ChapterFileFormat { epub, pdf, cbz }

@Freezed(unionKey: 'type', fallbackUnion: 'images')
sealed class ChapterDetails with _$ChapterDetails {
  const factory ChapterDetails.images({
    required String id,
    required String mangaId,
    required List<String> pages,
  }) = ImageChapterDetails;

  const factory ChapterDetails.html({
    required String id,
    required String mangaId,
    required String html,
  }) = HtmlChapterDetails;

  const factory ChapterDetails.file({
    required String id,
    required String mangaId,
    required ChapterFileFormat format,
    required PaperbackRequest request,
  }) = FileChapterDetails;

  factory ChapterDetails.fromJson(Map<String, dynamic> json) =>
      _$ChapterDetailsFromJson(json);
}

enum DiscoverSectionType {
  featured,
  simpleCarousel,
  prominentCarousel,
  chapterUpdates,
  genres,
}

class DiscoverSectionTypeParser
    implements JsonConverter<DiscoverSectionType, dynamic> {
  const DiscoverSectionTypeParser();

  @override
  DiscoverSectionType fromJson(dynamic type) =>
      DiscoverSectionType.values.elementAt(type);

  @override
  dynamic toJson(DiscoverSectionType type) => type.index;
}

@freezed
abstract class DiscoverSection with _$DiscoverSection {
  const factory DiscoverSection({
    required String id,
    required String title,
    String? subtitle,
    @DiscoverSectionTypeParser() required DiscoverSectionType type,
  }) = _DiscoverSection;

  factory DiscoverSection.fromJson(Map<String, dynamic> json) =>
      _$DiscoverSectionFromJson(json);
}

/// Reads a string that some extensions send as a number.
///
/// Paperback types [ChapterUpdatesCarouselItem.chapterId] as a string, but
/// MangaDot passes through a number from its API.
class LenientStringParser implements JsonConverter<String, Object> {
  const LenientStringParser();

  @override
  String fromJson(Object value) =>
      value is num ? value.toString() : value as String;

  @override
  Object toJson(String value) => value;
}

@Freezed(unionKey: 'type')
sealed class DiscoverSectionItem with _$DiscoverSectionItem {
  const factory DiscoverSectionItem.genresCarouselItem({
    required SearchQuery searchQuery,
    required String name,
    dynamic metadata,
    @NullableContentRatingParser() ContentRating? contentRating,
  }) = GenresCarouselItem;

  const factory DiscoverSectionItem.chapterUpdatesCarouselItem({
    required String mangaId,
    @LenientStringParser() required String chapterId,
    required String imageUrl,
    required String title,
    String? subtitle,
    @NullableTimestampSerializer() DateTime? publishDate,
    dynamic metadata,
    @NullableContentRatingParser() ContentRating? contentRating,
  }) = ChapterUpdatesCarouselItem;

  const factory DiscoverSectionItem.prominentCarouselItem({
    required String mangaId,
    required String imageUrl,
    required String title,
    String? subtitle,
    dynamic metadata,
    @NullableContentRatingParser() ContentRating? contentRating,
  }) = ProminentCarouselItem;

  const factory DiscoverSectionItem.simpleCarouselItem({
    required String mangaId,
    required String imageUrl,
    required String title,
    String? subtitle,
    dynamic metadata,
    @NullableContentRatingParser() ContentRating? contentRating,
  }) = SimpleCarouselItem;

  const factory DiscoverSectionItem.featuredCarouselItem({
    required String mangaId,
    required String imageUrl,
    required String title,
    String? supertitle,
    String? summary,
    List<InfoItem>? infoItems,
    dynamic metadata,
    @NullableContentRatingParser() ContentRating? contentRating,
  }) = FeaturedCarouselItem;

  factory DiscoverSectionItem.fromJson(Map<String, dynamic> json) =>
      _$DiscoverSectionItemFromJson(json);

  /// Decodes an item returned for [section], inferring a missing `type`.
  ///
  /// Items are rendered by their section's type. Some extensions omit the
  /// discriminator. Only a missing key is inferred; an explicit type is
  /// decoded as given, and sections whose items need extra fields
  /// (`chapterUpdates`, `genres`) are not inferred.
  factory DiscoverSectionItem.fromSectionJson(
    Map<String, dynamic> json,
    DiscoverSection section,
  ) {
    if (json.containsKey('type')) {
      return DiscoverSectionItem.fromJson(json);
    }

    final inferred = switch (section.type) {
      DiscoverSectionType.featured => 'featuredCarouselItem',
      DiscoverSectionType.simpleCarousel => 'simpleCarouselItem',
      DiscoverSectionType.prominentCarousel => 'prominentCarouselItem',
      DiscoverSectionType.chapterUpdates || DiscoverSectionType.genres => null,
    };

    return DiscoverSectionItem.fromJson(
      inferred == null ? json : {...json, 'type': inferred},
    );
  }
}

@freezed
abstract class InfoItem with _$InfoItem {
  const factory InfoItem({required String symbol, required String text}) =
      _InfoItem;

  factory InfoItem.fromJson(Map<String, dynamic> json) =>
      _$InfoItemFromJson(json);
}

typedef SelectorID = String;
typedef FormID = String;

enum RowStyle { warning, error, success, tinted }

@freezed
abstract class LabelRowValue with _$LabelRowValue {
  const factory LabelRowValue({String? text, String? symbol, RowStyle? style}) =
      _LabelRowValue;

  factory LabelRowValue.fromJson(Map<String, dynamic> json) =>
      _$LabelRowValueFromJson(json);
}

class LabelRowValueConverter implements JsonConverter<dynamic, dynamic> {
  const LabelRowValueConverter();

  @override
  dynamic fromJson(dynamic json) {
    if (json is String) return json;
    if (json is Map<String, dynamic>) return LabelRowValue.fromJson(json);
    return null;
  }

  @override
  dynamic toJson(dynamic object) {
    if (object is String) return object;
    if (object is LabelRowValue) return object.toJson();
    return null;
  }
}

@Freezed(unionKey: 'type', fallbackUnion: 'unsupported')
sealed class FormItemElement with _$FormItemElement {
  const factory FormItemElement.labelRow({
    required String id,
    required bool isHidden,

    /// Keeps the row visible, but dimmed and unresponsive. Sent by
    /// extensions built against 1.0.0-alpha.95 or later.
    @Default(false) bool isDisabled,
    required String title,
    String? subtitle,
    @LabelRowValueConverter() dynamic value, // String | LabelRowValue
    RowStyle? style,
    SelectorID? onSelect, // () => Promise<void>
  }) = LabelRowElement;

  const factory FormItemElement.inputRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    required String value,
    bool? isSecureEntry,
    required SelectorID onValueChange, // (value: string) => Promise<void>
  }) = InputRowElement;

  const factory FormItemElement.toggleRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    required bool value,
    required SelectorID onValueChange, // (value: boolean) => Promise<void>
  }) = ToggleRowElement;

  const factory FormItemElement.buttonRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    required SelectorID onSelect, // () => Promise<void>
  }) = ButtonRowElement;

  const factory FormItemElement.navigationRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    String? subtitle,
    String? value,
    required FormID form,
  }) = NavigationRowElement;

  const factory FormItemElement.stepperRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    String? subtitle,
    required num value,
    required num minValue,
    required num maxValue,
    required num stepValue,
    required bool loopOver,
    required SelectorID onValueChange, // (value: number) => Promise<void>
  }) = StepperRowElement;

  const factory FormItemElement.oauthButtonRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    String? subtitle,
    required SelectorID
    onSuccess, // (refreshToken: string, accessToken: string) => Promise<void>
    required String authorizeEndpoint,
    required OAuthResponseType responseType,
    String? clientId,
    String? redirectUri,
    List<String>? scopes,
  }) = OAuthButtonRowElement;

  const factory FormItemElement.webViewRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
  }) = WebViewRowElement;

  /// A pull-down menu. With [value] set, the chosen item's title is shown on
  /// the row and checked in the menu; without it the items are plain actions.
  const factory FormItemElement.menuRow({
    required String id,
    required bool isHidden,
    @Default(false) bool isDisabled,
    required String title,
    String? subtitle,
    required List<MenuRowItem> items,
    String? value,
    required SelectorID onSelect, // (itemId: string) => Promise<void>
  }) = MenuRowElement;

  /// A row type this host does not know yet.
  const factory FormItemElement.unsupported({
    required String id,
    @Default(false) bool isHidden,
    @Default(false) bool isDisabled,
  }) = UnsupportedRowElement;

  factory FormItemElement.fromJson(Map<String, dynamic> json) =>
      _$FormItemElementFromJson(json);
}

@freezed
abstract class MenuRowItem with _$MenuRowItem {
  const factory MenuRowItem({required String id, required String title}) =
      _MenuRowItem;

  factory MenuRowItem.fromJson(Map<String, dynamic> json) =>
      _$MenuRowItemFromJson(json);
}

@Freezed(unionKey: 'type', fallbackUnion: 'flowSection')
sealed class FormSectionElement with _$FormSectionElement {
  const factory FormSectionElement.flowSection({
    required String id,
    String? header,
    String? footer,
    required List<FormItemElement> items,
  }) = FlowSectionElement;

  const factory FormSectionElement.listSection({
    required String id,
    String? header,
    String? footer,
    required List<FormItemElement> items,
    required bool allowDeletion,
    required bool allowAddition,
    required bool allowReorder,
    SelectorID?
    onReorder, // (srcIndex: number, destIndex: number) => Promise<void>
    SelectorID? onDeletion, // (index: number) => Promise<void>
    SelectorID? onAddition, // () => Promise<void>
  }) = ListSectionElement;

  factory FormSectionElement.fromJson(Map<String, dynamic> json) =>
      _$FormSectionElementFromJson(json);
}

@freezed
abstract class ExecuteInWebViewSource with _$ExecuteInWebViewSource {
  const factory ExecuteInWebViewSource({
    required String html,
    required String baseUrl,
    required bool loadCSS,
    required bool loadImages,
    String? userAgent,
  }) = _ExecuteInWebViewSource;

  factory ExecuteInWebViewSource.fromJson(Map<String, dynamic> json) =>
      _$ExecuteInWebViewSourceFromJson(json);
}

@freezed
abstract class PaperbackCookie with _$PaperbackCookie {
  const factory PaperbackCookie({
    required String name,
    required String value,
    required String domain,
    String? path,
    DateTime? created,
    DateTime? expires,
  }) = _PaperbackCookie;

  factory PaperbackCookie.fromJson(Map<String, dynamic> json) =>
      _$PaperbackCookieFromJson(json);
}

@freezed
abstract class WebViewStorage with _$WebViewStorage {
  const factory WebViewStorage({@Default([]) List<PaperbackCookie> cookies}) =
      _WebViewStorage;

  factory WebViewStorage.fromJson(Map<String, dynamic> json) =>
      _$WebViewStorageFromJson(json);
}

@freezed
abstract class ExecuteInWebViewContext with _$ExecuteInWebViewContext {
  const factory ExecuteInWebViewContext({
    required ExecuteInWebViewSource source,
    required String inject,
    @Default(WebViewStorage()) WebViewStorage storage,
  }) = _ExecuteInWebViewContext;

  factory ExecuteInWebViewContext.fromJson(Map<String, dynamic> json) =>
      _$ExecuteInWebViewContextFromJson(json);
}

@freezed
abstract class WebViewExecutionResult with _$WebViewExecutionResult {
  const factory WebViewExecutionResult({
    required dynamic result,
    @Default(WebViewStorage()) WebViewStorage storage,
  }) = _WebViewExecutionResult;

  factory WebViewExecutionResult.fromJson(Map<String, dynamic> json) =>
      _$WebViewExecutionResultFromJson(json);
}

class FormConfirmationException implements Exception {
  final String message;
  final String onConfirmation;

  FormConfirmationException({
    required this.message,
    required this.onConfirmation,
  });

  @override
  String toString() => 'FormConfirmationException: $message';
}
