// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
WebSeriesRef _$WebSeriesRefFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'proxy':
          return ProxySeriesRef.fromJson(
            json
          );
                case 'extension':
          return ExtensionSeriesRef.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'WebSeriesRef',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$WebSeriesRef {



  /// Serializes this WebSeriesRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebSeriesRef);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WebSeriesRef()';
}


}

/// @nodoc
class $WebSeriesRefCopyWith<$Res>  {
$WebSeriesRefCopyWith(WebSeriesRef _, $Res Function(WebSeriesRef) __);
}



/// @nodoc
@JsonSerializable()

class ProxySeriesRef extends WebSeriesRef {
  const ProxySeriesRef({required this.proxyId, required this.seriesId,  String? $type}): $type = $type ?? 'proxy',super._();
  factory ProxySeriesRef.fromJson(Map<String, dynamic> json) => _$ProxySeriesRefFromJson(json);

 final  String proxyId;
 final  String seriesId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of WebSeriesRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProxySeriesRefCopyWith<ProxySeriesRef> get copyWith => _$ProxySeriesRefCopyWithImpl<ProxySeriesRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProxySeriesRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProxySeriesRef&&(identical(other.proxyId, proxyId) || other.proxyId == proxyId)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,proxyId,seriesId);
}

@override
String toString() {
    return 'WebSeriesRef.proxy(proxyId: $proxyId, seriesId: $seriesId)';
}


}

/// @nodoc
abstract mixin class $ProxySeriesRefCopyWith<$Res> implements $WebSeriesRefCopyWith<$Res> {
  factory $ProxySeriesRefCopyWith(ProxySeriesRef value, $Res Function(ProxySeriesRef) _then) = _$ProxySeriesRefCopyWithImpl;
@useResult
$Res call({
 String proxyId, String seriesId
});




}
/// @nodoc
class _$ProxySeriesRefCopyWithImpl<$Res>
    implements $ProxySeriesRefCopyWith<$Res> {
  _$ProxySeriesRefCopyWithImpl(this._self, this._then);

  final ProxySeriesRef _self;
  final $Res Function(ProxySeriesRef) _then;

/// Create a copy of WebSeriesRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? proxyId = null,Object? seriesId = null,}) {
  return _then(ProxySeriesRef(
proxyId: null == proxyId ? _self.proxyId : proxyId // ignore: cast_nullable_to_non_nullable
as String,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ExtensionSeriesRef extends WebSeriesRef {
  const ExtensionSeriesRef({required this.sourceId, required this.mangaId,  String? $type}): $type = $type ?? 'extension',super._();
  factory ExtensionSeriesRef.fromJson(Map<String, dynamic> json) => _$ExtensionSeriesRefFromJson(json);

 final  String sourceId;
 final  String mangaId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of WebSeriesRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExtensionSeriesRefCopyWith<ExtensionSeriesRef> get copyWith => _$ExtensionSeriesRefCopyWithImpl<ExtensionSeriesRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExtensionSeriesRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExtensionSeriesRef&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceId,mangaId);
}

@override
String toString() {
    return 'WebSeriesRef.extension(sourceId: $sourceId, mangaId: $mangaId)';
}


}

/// @nodoc
abstract mixin class $ExtensionSeriesRefCopyWith<$Res> implements $WebSeriesRefCopyWith<$Res> {
  factory $ExtensionSeriesRefCopyWith(ExtensionSeriesRef value, $Res Function(ExtensionSeriesRef) _then) = _$ExtensionSeriesRefCopyWithImpl;
@useResult
$Res call({
 String sourceId, String mangaId
});




}
/// @nodoc
class _$ExtensionSeriesRefCopyWithImpl<$Res>
    implements $ExtensionSeriesRefCopyWith<$Res> {
  _$ExtensionSeriesRefCopyWithImpl(this._self, this._then);

  final ExtensionSeriesRef _self;
  final $Res Function(ExtensionSeriesRef) _then;

/// Create a copy of WebSeriesRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sourceId = null,Object? mangaId = null,}) {
  return _then(ExtensionSeriesRef(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WebChapterRef {

 WebSeriesRef get series; String get chapterId;
/// Create a copy of WebChapterRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebChapterRefCopyWith<WebChapterRef> get copyWith => _$WebChapterRefCopyWithImpl<WebChapterRef>(this as WebChapterRef, _$identity);

  /// Serializes this WebChapterRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WebChapterRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebChapterRef&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.chapterId, _this.chapterId) || other.chapterId == _this.chapterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WebChapterRef;
  return Object.hash(runtimeType,_this.series,_this.chapterId);
}

@override
String toString() {
  final _this = this as WebChapterRef;
  return 'WebChapterRef(series: ${_this.series}, chapterId: ${_this.chapterId})';
}


}

/// @nodoc
abstract mixin class $WebChapterRefCopyWith<$Res>  {
  factory $WebChapterRefCopyWith(WebChapterRef value, $Res Function(WebChapterRef) _then) = _$WebChapterRefCopyWithImpl;
@useResult
$Res call({
 WebSeriesRef series, String chapterId
});


$WebSeriesRefCopyWith<$Res> get series;

}
/// @nodoc
class _$WebChapterRefCopyWithImpl<$Res>
    implements $WebChapterRefCopyWith<$Res> {
  _$WebChapterRefCopyWithImpl(this._self, this._then);

  final WebChapterRef _self;
  final $Res Function(WebChapterRef) _then;

/// Create a copy of WebChapterRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = null,Object? chapterId = null,}) {
  return _then(WebChapterRef(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as WebSeriesRef,chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of WebChapterRef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebSeriesRefCopyWith<$Res> get series {
  
  return $WebSeriesRefCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}



/// @nodoc

@JsonSerializable(explicitToJson: true)
class _WebChapterRef extends WebChapterRef {
  const _WebChapterRef({required this.series, required this.chapterId}): super._();
  factory _WebChapterRef.fromJson(Map<String, dynamic> json) => _$WebChapterRefFromJson(json);

@override final  WebSeriesRef series;
@override final  String chapterId;

/// Create a copy of WebChapterRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebChapterRefCopyWith<_WebChapterRef> get copyWith => __$WebChapterRefCopyWithImpl<_WebChapterRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebChapterRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebChapterRef&&(identical(other.series, series) || other.series == series)&&(identical(other.chapterId, chapterId) || other.chapterId == chapterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,series,chapterId);
}

@override
String toString() {
    return 'WebChapterRef(series: $series, chapterId: $chapterId)';
}


}

/// @nodoc
abstract mixin class _$WebChapterRefCopyWith<$Res> implements $WebChapterRefCopyWith<$Res> {
  factory _$WebChapterRefCopyWith(_WebChapterRef value, $Res Function(_WebChapterRef) _then) = __$WebChapterRefCopyWithImpl;
@override @useResult
$Res call({
 WebSeriesRef series, String chapterId
});


@override $WebSeriesRefCopyWith<$Res> get series;

}
/// @nodoc
class __$WebChapterRefCopyWithImpl<$Res>
    implements _$WebChapterRefCopyWith<$Res> {
  __$WebChapterRefCopyWithImpl(this._self, this._then);

  final _WebChapterRef _self;
  final $Res Function(_WebChapterRef) _then;

/// Create a copy of WebChapterRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = null,Object? chapterId = null,}) {
  return _then(_WebChapterRef(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as WebSeriesRef,chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of WebChapterRef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebSeriesRefCopyWith<$Res> get series {
  
  return $WebSeriesRefCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}


/// @nodoc
mixin _$ResolvedWebLink {

 WebSeriesRef get series; String? get initialChapterId;
/// Create a copy of ResolvedWebLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResolvedWebLinkCopyWith<ResolvedWebLink> get copyWith => _$ResolvedWebLinkCopyWithImpl<ResolvedWebLink>(this as ResolvedWebLink, _$identity);

  /// Serializes this ResolvedWebLink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResolvedWebLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResolvedWebLink&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.initialChapterId, _this.initialChapterId) || other.initialChapterId == _this.initialChapterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResolvedWebLink;
  return Object.hash(runtimeType,_this.series,_this.initialChapterId);
}

@override
String toString() {
  final _this = this as ResolvedWebLink;
  return 'ResolvedWebLink(series: ${_this.series}, initialChapterId: ${_this.initialChapterId})';
}


}

/// @nodoc
abstract mixin class $ResolvedWebLinkCopyWith<$Res>  {
  factory $ResolvedWebLinkCopyWith(ResolvedWebLink value, $Res Function(ResolvedWebLink) _then) = _$ResolvedWebLinkCopyWithImpl;
@useResult
$Res call({
 WebSeriesRef series, String? initialChapterId
});


$WebSeriesRefCopyWith<$Res> get series;

}
/// @nodoc
class _$ResolvedWebLinkCopyWithImpl<$Res>
    implements $ResolvedWebLinkCopyWith<$Res> {
  _$ResolvedWebLinkCopyWithImpl(this._self, this._then);

  final ResolvedWebLink _self;
  final $Res Function(ResolvedWebLink) _then;

/// Create a copy of ResolvedWebLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = null,Object? initialChapterId = freezed,}) {
  return _then(ResolvedWebLink(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as WebSeriesRef,initialChapterId: freezed == initialChapterId ? _self.initialChapterId : initialChapterId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ResolvedWebLink
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebSeriesRefCopyWith<$Res> get series {
  
  return $WebSeriesRefCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}



/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ResolvedWebLink extends ResolvedWebLink {
  const _ResolvedWebLink({required this.series, this.initialChapterId}): super._();
  factory _ResolvedWebLink.fromJson(Map<String, dynamic> json) => _$ResolvedWebLinkFromJson(json);

@override final  WebSeriesRef series;
@override final  String? initialChapterId;

/// Create a copy of ResolvedWebLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResolvedWebLinkCopyWith<_ResolvedWebLink> get copyWith => __$ResolvedWebLinkCopyWithImpl<_ResolvedWebLink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResolvedWebLinkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResolvedWebLink&&(identical(other.series, series) || other.series == series)&&(identical(other.initialChapterId, initialChapterId) || other.initialChapterId == initialChapterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,series,initialChapterId);
}

@override
String toString() {
    return 'ResolvedWebLink(series: $series, initialChapterId: $initialChapterId)';
}


}

/// @nodoc
abstract mixin class _$ResolvedWebLinkCopyWith<$Res> implements $ResolvedWebLinkCopyWith<$Res> {
  factory _$ResolvedWebLinkCopyWith(_ResolvedWebLink value, $Res Function(_ResolvedWebLink) _then) = __$ResolvedWebLinkCopyWithImpl;
@override @useResult
$Res call({
 WebSeriesRef series, String? initialChapterId
});


@override $WebSeriesRefCopyWith<$Res> get series;

}
/// @nodoc
class __$ResolvedWebLinkCopyWithImpl<$Res>
    implements _$ResolvedWebLinkCopyWith<$Res> {
  __$ResolvedWebLinkCopyWithImpl(this._self, this._then);

  final _ResolvedWebLink _self;
  final $Res Function(_ResolvedWebLink) _then;

/// Create a copy of ResolvedWebLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = null,Object? initialChapterId = freezed,}) {
  return _then(_ResolvedWebLink(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as WebSeriesRef,initialChapterId: freezed == initialChapterId ? _self.initialChapterId : initialChapterId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ResolvedWebLink
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebSeriesRefCopyWith<$Res> get series {
  
  return $WebSeriesRefCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}


/// @nodoc
mixin _$UpdateFeedItem {

 HistoryLink get link; WebManga get manga;
/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateFeedItemCopyWith<UpdateFeedItem> get copyWith => _$UpdateFeedItemCopyWithImpl<UpdateFeedItem>(this as UpdateFeedItem, _$identity);

  /// Serializes this UpdateFeedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateFeedItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateFeedItem&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.manga, _this.manga) || other.manga == _this.manga));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateFeedItem;
  return Object.hash(runtimeType,_this.link,_this.manga);
}

@override
String toString() {
  final _this = this as UpdateFeedItem;
  return 'UpdateFeedItem(link: ${_this.link}, manga: ${_this.manga})';
}


}

/// @nodoc
abstract mixin class $UpdateFeedItemCopyWith<$Res>  {
  factory $UpdateFeedItemCopyWith(UpdateFeedItem value, $Res Function(UpdateFeedItem) _then) = _$UpdateFeedItemCopyWithImpl;
@useResult
$Res call({
 HistoryLink link, WebManga manga
});


$HistoryLinkCopyWith<$Res> get link;$WebMangaCopyWith<$Res> get manga;

}
/// @nodoc
class _$UpdateFeedItemCopyWithImpl<$Res>
    implements $UpdateFeedItemCopyWith<$Res> {
  _$UpdateFeedItemCopyWithImpl(this._self, this._then);

  final UpdateFeedItem _self;
  final $Res Function(UpdateFeedItem) _then;

/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? link = null,Object? manga = null,}) {
  return _then(UpdateFeedItem(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as HistoryLink,manga: null == manga ? _self.manga : manga // ignore: cast_nullable_to_non_nullable
as WebManga,
  ));
}
/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryLinkCopyWith<$Res> get link {
  
  return $HistoryLinkCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebMangaCopyWith<$Res> get manga {
  
  return $WebMangaCopyWith<$Res>(_self.manga, (value) {
    return _then(_self.copyWith(manga: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _UpdateFeedItem implements UpdateFeedItem {
  const _UpdateFeedItem({required this.link, required this.manga});
  factory _UpdateFeedItem.fromJson(Map<String, dynamic> json) => _$UpdateFeedItemFromJson(json);

@override final  HistoryLink link;
@override final  WebManga manga;

/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateFeedItemCopyWith<_UpdateFeedItem> get copyWith => __$UpdateFeedItemCopyWithImpl<_UpdateFeedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateFeedItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateFeedItem&&(identical(other.link, link) || other.link == link)&&(identical(other.manga, manga) || other.manga == manga));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,link,manga);
}

@override
String toString() {
    return 'UpdateFeedItem(link: $link, manga: $manga)';
}


}

/// @nodoc
abstract mixin class _$UpdateFeedItemCopyWith<$Res> implements $UpdateFeedItemCopyWith<$Res> {
  factory _$UpdateFeedItemCopyWith(_UpdateFeedItem value, $Res Function(_UpdateFeedItem) _then) = __$UpdateFeedItemCopyWithImpl;
@override @useResult
$Res call({
 HistoryLink link, WebManga manga
});


@override $HistoryLinkCopyWith<$Res> get link;@override $WebMangaCopyWith<$Res> get manga;

}
/// @nodoc
class __$UpdateFeedItemCopyWithImpl<$Res>
    implements _$UpdateFeedItemCopyWith<$Res> {
  __$UpdateFeedItemCopyWithImpl(this._self, this._then);

  final _UpdateFeedItem _self;
  final $Res Function(_UpdateFeedItem) _then;

/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? link = null,Object? manga = null,}) {
  return _then(_UpdateFeedItem(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as HistoryLink,manga: null == manga ? _self.manga : manga // ignore: cast_nullable_to_non_nullable
as WebManga,
  ));
}

/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryLinkCopyWith<$Res> get link {
  
  return $HistoryLinkCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}/// Create a copy of UpdateFeedItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebMangaCopyWith<$Res> get manga {
  
  return $WebMangaCopyWith<$Res>(_self.manga, (value) {
    return _then(_self.copyWith(manga: value));
  });
}
}


/// @nodoc
mixin _$HistoryLink {


/// Create a copy of HistoryLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryLinkCopyWith<HistoryLink> get copyWith => _$HistoryLinkCopyWithImpl<HistoryLink>(this as HistoryLink, _$identity);





@override
String toString() {
  final _this = this as HistoryLink;
  return 'HistoryLink(dbid: ${_this.dbid}, title: ${_this.title}, url: ${_this.url}, cover: ${_this.cover}, series: ${_this.series}, lastAccessed: ${_this.lastAccessed}, lists: ${_this.lists})';
}


}

/// @nodoc
abstract mixin class $HistoryLinkCopyWith<$Res>  {
  factory $HistoryLinkCopyWith(HistoryLink value, $Res Function(HistoryLink) _then) = _$HistoryLinkCopyWithImpl;
@useResult
$Res call({
 int dbid, String title, String url, String? cover, WebSeriesRef? series, DateTime? lastAccessed
});


$WebSeriesRefCopyWith<$Res>? get series;

}
/// @nodoc
class _$HistoryLinkCopyWithImpl<$Res>
    implements $HistoryLinkCopyWith<$Res> {
  _$HistoryLinkCopyWithImpl(this._self, this._then);

  final HistoryLink _self;
  final $Res Function(HistoryLink) _then;

/// Create a copy of HistoryLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dbid = null,Object? title = null,Object? url = null,Object? cover = freezed,Object? series = freezed,Object? lastAccessed = freezed,}) {
  return _then(HistoryLink(
dbid: null == dbid ? _self.dbid : dbid // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as WebSeriesRef?,lastAccessed: freezed == lastAccessed ? _self.lastAccessed : lastAccessed // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of HistoryLink
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebSeriesRefCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $WebSeriesRefCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}




/// @nodoc
mixin _$CubariChapterEntry {

 String get name; CubariChapter get chapter;
/// Create a copy of CubariChapterEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CubariChapterEntryCopyWith<CubariChapterEntry> get copyWith => _$CubariChapterEntryCopyWithImpl<CubariChapterEntry>(this as CubariChapterEntry, _$identity);

  /// Serializes this CubariChapterEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CubariChapterEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CubariChapterEntry&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CubariChapterEntry;
  return Object.hash(runtimeType,_this.name,_this.chapter);
}

@override
String toString() {
  final _this = this as CubariChapterEntry;
  return 'CubariChapterEntry(name: ${_this.name}, chapter: ${_this.chapter})';
}


}

/// @nodoc
abstract mixin class $CubariChapterEntryCopyWith<$Res>  {
  factory $CubariChapterEntryCopyWith(CubariChapterEntry value, $Res Function(CubariChapterEntry) _then) = _$CubariChapterEntryCopyWithImpl;
@useResult
$Res call({
 String name, CubariChapter chapter
});


$CubariChapterCopyWith<$Res> get chapter;

}
/// @nodoc
class _$CubariChapterEntryCopyWithImpl<$Res>
    implements $CubariChapterEntryCopyWith<$Res> {
  _$CubariChapterEntryCopyWithImpl(this._self, this._then);

  final CubariChapterEntry _self;
  final $Res Function(CubariChapterEntry) _then;

/// Create a copy of CubariChapterEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? chapter = null,}) {
  return _then(CubariChapterEntry(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as CubariChapter,
  ));
}
/// Create a copy of CubariChapterEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CubariChapterCopyWith<$Res> get chapter {
  
  return $CubariChapterCopyWith<$Res>(_self.chapter, (value) {
    return _then(_self.copyWith(chapter: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _CubariChapterEntry extends CubariChapterEntry {
  const _CubariChapterEntry({required this.name, required this.chapter}): super._();
  factory _CubariChapterEntry.fromJson(Map<String, dynamic> json) => _$CubariChapterEntryFromJson(json);

@override final  String name;
@override final  CubariChapter chapter;

/// Create a copy of CubariChapterEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CubariChapterEntryCopyWith<_CubariChapterEntry> get copyWith => __$CubariChapterEntryCopyWithImpl<_CubariChapterEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CubariChapterEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CubariChapterEntry&&(identical(other.name, name) || other.name == name)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,chapter);
}

@override
String toString() {
    return 'CubariChapterEntry(name: $name, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class _$CubariChapterEntryCopyWith<$Res> implements $CubariChapterEntryCopyWith<$Res> {
  factory _$CubariChapterEntryCopyWith(_CubariChapterEntry value, $Res Function(_CubariChapterEntry) _then) = __$CubariChapterEntryCopyWithImpl;
@override @useResult
$Res call({
 String name, CubariChapter chapter
});


@override $CubariChapterCopyWith<$Res> get chapter;

}
/// @nodoc
class __$CubariChapterEntryCopyWithImpl<$Res>
    implements _$CubariChapterEntryCopyWith<$Res> {
  __$CubariChapterEntryCopyWithImpl(this._self, this._then);

  final _CubariChapterEntry _self;
  final $Res Function(_CubariChapterEntry) _then;

/// Create a copy of CubariChapterEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? chapter = null,}) {
  return _then(_CubariChapterEntry(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as CubariChapter,
  ));
}

/// Create a copy of CubariChapterEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CubariChapterCopyWith<$Res> get chapter {
  
  return $CubariChapterCopyWith<$Res>(_self.chapter, (value) {
    return _then(_self.copyWith(chapter: value));
  });
}
}

/// @nodoc
mixin _$WebChapterItem {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebChapterItem);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WebChapterItem()';
}


}

/// @nodoc
class $WebChapterItemCopyWith<$Res>  {
$WebChapterItemCopyWith(WebChapterItem _, $Res Function(WebChapterItem) __);
}



/// @nodoc


class WebChapterItemCubari extends WebChapterItem {
  const WebChapterItemCubari(this.entry): super._();
  

 final  CubariChapterEntry entry;

/// Create a copy of WebChapterItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebChapterItemCubariCopyWith<WebChapterItemCubari> get copyWith => _$WebChapterItemCubariCopyWithImpl<WebChapterItemCubari>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebChapterItemCubari&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entry);
}

@override
String toString() {
    return 'WebChapterItem.cubari(entry: $entry)';
}


}

/// @nodoc
abstract mixin class $WebChapterItemCubariCopyWith<$Res> implements $WebChapterItemCopyWith<$Res> {
  factory $WebChapterItemCubariCopyWith(WebChapterItemCubari value, $Res Function(WebChapterItemCubari) _then) = _$WebChapterItemCubariCopyWithImpl;
@useResult
$Res call({
 CubariChapterEntry entry
});


$CubariChapterEntryCopyWith<$Res> get entry;

}
/// @nodoc
class _$WebChapterItemCubariCopyWithImpl<$Res>
    implements $WebChapterItemCubariCopyWith<$Res> {
  _$WebChapterItemCubariCopyWithImpl(this._self, this._then);

  final WebChapterItemCubari _self;
  final $Res Function(WebChapterItemCubari) _then;

/// Create a copy of WebChapterItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(WebChapterItemCubari(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as CubariChapterEntry,
  ));
}

/// Create a copy of WebChapterItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CubariChapterEntryCopyWith<$Res> get entry {
  
  return $CubariChapterEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class WebChapterItemExtension extends WebChapterItem {
  const WebChapterItemExtension(this.chapter): super._();
  

 final  Chapter chapter;

/// Create a copy of WebChapterItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebChapterItemExtensionCopyWith<WebChapterItemExtension> get copyWith => _$WebChapterItemExtensionCopyWithImpl<WebChapterItemExtension>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebChapterItemExtension&&(identical(other.chapter, chapter) || other.chapter == chapter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chapter);
}

@override
String toString() {
    return 'WebChapterItem.extension(chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class $WebChapterItemExtensionCopyWith<$Res> implements $WebChapterItemCopyWith<$Res> {
  factory $WebChapterItemExtensionCopyWith(WebChapterItemExtension value, $Res Function(WebChapterItemExtension) _then) = _$WebChapterItemExtensionCopyWithImpl;
@useResult
$Res call({
 Chapter chapter
});


$ChapterCopyWith<$Res> get chapter;

}
/// @nodoc
class _$WebChapterItemExtensionCopyWithImpl<$Res>
    implements $WebChapterItemExtensionCopyWith<$Res> {
  _$WebChapterItemExtensionCopyWithImpl(this._self, this._then);

  final WebChapterItemExtension _self;
  final $Res Function(WebChapterItemExtension) _then;

/// Create a copy of WebChapterItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chapter = null,}) {
  return _then(WebChapterItemExtension(
null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as Chapter,
  ));
}

/// Create a copy of WebChapterItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterCopyWith<$Res> get chapter {
  
  return $ChapterCopyWith<$Res>(_self.chapter, (value) {
    return _then(_self.copyWith(chapter: value));
  });
}
}

WebManga _$WebMangaFromJson(
  Map<String, dynamic> json
) {
        switch (json['source_type']) {
                  case 'cubari':
          return WebMangaCubari.fromJson(
            json
          );
                case 'extension':
          return WebMangaExtension.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'source_type',
  'WebManga',
  'Invalid union type "${json['source_type']}"!'
);
        }
      
}

/// @nodoc
mixin _$WebManga {



  /// Serializes this WebManga to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebManga);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WebManga()';
}


}

/// @nodoc
class $WebMangaCopyWith<$Res>  {
$WebMangaCopyWith(WebManga _, $Res Function(WebManga) __);
}



/// @nodoc

@JsonSerializable(explicitToJson: true)
class WebMangaCubari extends WebManga {
  const WebMangaCubari({required this.title, required this.description, required this.artist, required this.author, required this.cover,  Map<String, String>? groups, @JsonKey(name: 'chapters')@CubariChapterListConverter() required  List<CubariChapterEntry> cubariChapters,  String? $type}): _groups = groups,_cubariChapters = cubariChapters,$type = $type ?? 'cubari',super._();
  factory WebMangaCubari.fromJson(Map<String, dynamic> json) => _$WebMangaCubariFromJson(json);

 final  String title;
 final  String description;
 final  String artist;
 final  String author;
 final  String cover;
 final  Map<String, String>? _groups;
 Map<String, String>? get groups {
  final value = _groups;
  if (value == null) return null;
  if (_groups is EqualUnmodifiableMapView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<CubariChapterEntry> _cubariChapters;
@JsonKey(name: 'chapters')@CubariChapterListConverter() List<CubariChapterEntry> get cubariChapters {
  if (_cubariChapters is EqualUnmodifiableListView) return _cubariChapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cubariChapters);
}


@JsonKey(name: 'source_type')
final String $type;


/// Create a copy of WebManga
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebMangaCubariCopyWith<WebMangaCubari> get copyWith => _$WebMangaCubariCopyWithImpl<WebMangaCubari>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebMangaCubariToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebMangaCubari&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.author, author) || other.author == author)&&(identical(other.cover, cover) || other.cover == cover)&&const DeepCollectionEquality().equals(other.groups, _groups)&&const DeepCollectionEquality().equals(other.cubariChapters, _cubariChapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,description,artist,author,cover,const DeepCollectionEquality().hash(_groups),const DeepCollectionEquality().hash(_cubariChapters));
}

@override
String toString() {
    return 'WebManga.cubari(title: $title, description: $description, artist: $artist, author: $author, cover: $cover, groups: $groups, cubariChapters: $cubariChapters)';
}


}

/// @nodoc
abstract mixin class $WebMangaCubariCopyWith<$Res> implements $WebMangaCopyWith<$Res> {
  factory $WebMangaCubariCopyWith(WebMangaCubari value, $Res Function(WebMangaCubari) _then) = _$WebMangaCubariCopyWithImpl;
@useResult
$Res call({
 String title, String description, String artist, String author, String cover, Map<String, String>? groups,@JsonKey(name: 'chapters')@CubariChapterListConverter() List<CubariChapterEntry> cubariChapters
});




}
/// @nodoc
class _$WebMangaCubariCopyWithImpl<$Res>
    implements $WebMangaCubariCopyWith<$Res> {
  _$WebMangaCubariCopyWithImpl(this._self, this._then);

  final WebMangaCubari _self;
  final $Res Function(WebMangaCubari) _then;

/// Create a copy of WebManga
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? artist = null,Object? author = null,Object? cover = null,Object? groups = freezed,Object? cubariChapters = null,}) {
  return _then(WebMangaCubari(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,artist: null == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String,groups: freezed == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,cubariChapters: null == cubariChapters ? _self._cubariChapters : cubariChapters // ignore: cast_nullable_to_non_nullable
as List<CubariChapterEntry>,
  ));
}


}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class WebMangaExtension extends WebManga {
  const WebMangaExtension({required this.data, required  List<Chapter> chaptersList,  String? $type}): _chaptersList = chaptersList,$type = $type ?? 'extension',super._();
  factory WebMangaExtension.fromJson(Map<String, dynamic> json) => _$WebMangaExtensionFromJson(json);

 final  SourceManga data;
 final  List<Chapter> _chaptersList;
 List<Chapter> get chaptersList {
  if (_chaptersList is EqualUnmodifiableListView) return _chaptersList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chaptersList);
}


@JsonKey(name: 'source_type')
final String $type;


/// Create a copy of WebManga
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebMangaExtensionCopyWith<WebMangaExtension> get copyWith => _$WebMangaExtensionCopyWithImpl<WebMangaExtension>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebMangaExtensionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebMangaExtension&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.chaptersList, _chaptersList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,data,const DeepCollectionEquality().hash(_chaptersList));
}

@override
String toString() {
    return 'WebManga.extension(data: $data, chaptersList: $chaptersList)';
}


}

/// @nodoc
abstract mixin class $WebMangaExtensionCopyWith<$Res> implements $WebMangaCopyWith<$Res> {
  factory $WebMangaExtensionCopyWith(WebMangaExtension value, $Res Function(WebMangaExtension) _then) = _$WebMangaExtensionCopyWithImpl;
@useResult
$Res call({
 SourceManga data, List<Chapter> chaptersList
});


$SourceMangaCopyWith<$Res> get data;

}
/// @nodoc
class _$WebMangaExtensionCopyWithImpl<$Res>
    implements $WebMangaExtensionCopyWith<$Res> {
  _$WebMangaExtensionCopyWithImpl(this._self, this._then);

  final WebMangaExtension _self;
  final $Res Function(WebMangaExtension) _then;

/// Create a copy of WebManga
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? chaptersList = null,}) {
  return _then(WebMangaExtension(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SourceManga,chaptersList: null == chaptersList ? _self._chaptersList : chaptersList // ignore: cast_nullable_to_non_nullable
as List<Chapter>,
  ));
}

/// Create a copy of WebManga
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get data {
  
  return $SourceMangaCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$CubariChapter {

 String? get title; String? get volume;@EpochTimestampSerializer() DateTime? get lastUpdated;@MappedEpochTimestampSerializer() DateTime? get releaseDate; Map<String, dynamic> get groups;
/// Create a copy of CubariChapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CubariChapterCopyWith<CubariChapter> get copyWith => _$CubariChapterCopyWithImpl<CubariChapter>(this as CubariChapter, _$identity);

  /// Serializes this CubariChapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CubariChapter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CubariChapter&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.volume, _this.volume) || other.volume == _this.volume)&&(identical(other.lastUpdated, _this.lastUpdated) || other.lastUpdated == _this.lastUpdated)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&const DeepCollectionEquality().equals(other.groups, _this.groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CubariChapter;
  return Object.hash(runtimeType,_this.title,_this.volume,_this.lastUpdated,_this.releaseDate,const DeepCollectionEquality().hash(_this.groups));
}

@override
String toString() {
  final _this = this as CubariChapter;
  return 'CubariChapter(title: ${_this.title}, volume: ${_this.volume}, lastUpdated: ${_this.lastUpdated}, releaseDate: ${_this.releaseDate}, groups: ${_this.groups})';
}


}

/// @nodoc
abstract mixin class $CubariChapterCopyWith<$Res>  {
  factory $CubariChapterCopyWith(CubariChapter value, $Res Function(CubariChapter) _then) = _$CubariChapterCopyWithImpl;
@useResult
$Res call({
 String? title, String? volume,@EpochTimestampSerializer() DateTime? lastUpdated,@MappedEpochTimestampSerializer() DateTime? releaseDate, Map<String, dynamic> groups
});




}
/// @nodoc
class _$CubariChapterCopyWithImpl<$Res>
    implements $CubariChapterCopyWith<$Res> {
  _$CubariChapterCopyWithImpl(this._self, this._then);

  final CubariChapter _self;
  final $Res Function(CubariChapter) _then;

/// Create a copy of CubariChapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? volume = freezed,Object? lastUpdated = freezed,Object? releaseDate = freezed,Object? groups = null,}) {
  return _then(CubariChapter(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,volume: freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}



/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CubariChapter extends CubariChapter {
  const _CubariChapter({this.title, this.volume, @EpochTimestampSerializer() this.lastUpdated, @MappedEpochTimestampSerializer() this.releaseDate, required  Map<String, dynamic> groups}): _groups = groups,super._();
  factory _CubariChapter.fromJson(Map<String, dynamic> json) => _$CubariChapterFromJson(json);

@override final  String? title;
@override final  String? volume;
@override@EpochTimestampSerializer() final  DateTime? lastUpdated;
@override@MappedEpochTimestampSerializer() final  DateTime? releaseDate;
 final  Map<String, dynamic> _groups;
@override Map<String, dynamic> get groups {
  if (_groups is EqualUnmodifiableMapView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_groups);
}


/// Create a copy of CubariChapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CubariChapterCopyWith<_CubariChapter> get copyWith => __$CubariChapterCopyWithImpl<_CubariChapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CubariChapterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CubariChapter&&(identical(other.title, title) || other.title == title)&&(identical(other.volume, volume) || other.volume == volume)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other.groups, _groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,volume,lastUpdated,releaseDate,const DeepCollectionEquality().hash(_groups));
}

@override
String toString() {
    return 'CubariChapter(title: $title, volume: $volume, lastUpdated: $lastUpdated, releaseDate: $releaseDate, groups: $groups)';
}


}

/// @nodoc
abstract mixin class _$CubariChapterCopyWith<$Res> implements $CubariChapterCopyWith<$Res> {
  factory _$CubariChapterCopyWith(_CubariChapter value, $Res Function(_CubariChapter) _then) = __$CubariChapterCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? volume,@EpochTimestampSerializer() DateTime? lastUpdated,@MappedEpochTimestampSerializer() DateTime? releaseDate, Map<String, dynamic> groups
});




}
/// @nodoc
class __$CubariChapterCopyWithImpl<$Res>
    implements _$CubariChapterCopyWith<$Res> {
  __$CubariChapterCopyWithImpl(this._self, this._then);

  final _CubariChapter _self;
  final $Res Function(_CubariChapter) _then;

/// Create a copy of CubariChapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? volume = freezed,Object? lastUpdated = freezed,Object? releaseDate = freezed,Object? groups = null,}) {
  return _then(_CubariChapter(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,volume: freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ImgurPage {

 String get description; String get src;
/// Create a copy of ImgurPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImgurPageCopyWith<ImgurPage> get copyWith => _$ImgurPageCopyWithImpl<ImgurPage>(this as ImgurPage, _$identity);

  /// Serializes this ImgurPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImgurPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImgurPage&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.src, _this.src) || other.src == _this.src));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImgurPage;
  return Object.hash(runtimeType,_this.description,_this.src);
}

@override
String toString() {
  final _this = this as ImgurPage;
  return 'ImgurPage(description: ${_this.description}, src: ${_this.src})';
}


}

/// @nodoc
abstract mixin class $ImgurPageCopyWith<$Res>  {
  factory $ImgurPageCopyWith(ImgurPage value, $Res Function(ImgurPage) _then) = _$ImgurPageCopyWithImpl;
@useResult
$Res call({
 String description, String src
});




}
/// @nodoc
class _$ImgurPageCopyWithImpl<$Res>
    implements $ImgurPageCopyWith<$Res> {
  _$ImgurPageCopyWithImpl(this._self, this._then);

  final ImgurPage _self;
  final $Res Function(ImgurPage) _then;

/// Create a copy of ImgurPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? description = null,Object? src = null,}) {
  return _then(ImgurPage(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,src: null == src ? _self.src : src // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ImgurPage implements ImgurPage {
  const _ImgurPage({required this.description, required this.src});
  factory _ImgurPage.fromJson(Map<String, dynamic> json) => _$ImgurPageFromJson(json);

@override final  String description;
@override final  String src;

/// Create a copy of ImgurPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImgurPageCopyWith<_ImgurPage> get copyWith => __$ImgurPageCopyWithImpl<_ImgurPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImgurPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImgurPage&&(identical(other.description, description) || other.description == description)&&(identical(other.src, src) || other.src == src));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,description,src);
}

@override
String toString() {
    return 'ImgurPage(description: $description, src: $src)';
}


}

/// @nodoc
abstract mixin class _$ImgurPageCopyWith<$Res> implements $ImgurPageCopyWith<$Res> {
  factory _$ImgurPageCopyWith(_ImgurPage value, $Res Function(_ImgurPage) _then) = __$ImgurPageCopyWithImpl;
@override @useResult
$Res call({
 String description, String src
});




}
/// @nodoc
class __$ImgurPageCopyWithImpl<$Res>
    implements _$ImgurPageCopyWith<$Res> {
  __$ImgurPageCopyWithImpl(this._self, this._then);

  final _ImgurPage _self;
  final $Res Function(_ImgurPage) _then;

/// Create a copy of ImgurPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? description = null,Object? src = null,}) {
  return _then(_ImgurPage(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,src: null == src ? _self.src : src // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WebSourceInfo {


/// Create a copy of WebSourceInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebSourceInfoCopyWith<WebSourceInfo> get copyWith => _$WebSourceInfoCopyWithImpl<WebSourceInfo>(this as WebSourceInfo, _$identity);





@override
String toString() {
  final _this = this as WebSourceInfo;
  return 'WebSourceInfo(dbid: ${_this.dbid}, id: ${_this.id}, name: ${_this.name}, repo: ${_this.repo}, baseUrl: ${_this.baseUrl}, version: ${_this.version}, icon: ${_this.icon}, capabilities: ${_this.capabilities})';
}


}

/// @nodoc
abstract mixin class $WebSourceInfoCopyWith<$Res>  {
  factory $WebSourceInfoCopyWith(WebSourceInfo value, $Res Function(WebSourceInfo) _then) = _$WebSourceInfoCopyWithImpl;
@useResult
$Res call({
 int dbid, String id, String name, String repo, String? baseUrl, SupportedVersion version, String icon, List<SourceIntents> capabilities
});




}
/// @nodoc
class _$WebSourceInfoCopyWithImpl<$Res>
    implements $WebSourceInfoCopyWith<$Res> {
  _$WebSourceInfoCopyWithImpl(this._self, this._then);

  final WebSourceInfo _self;
  final $Res Function(WebSourceInfo) _then;

/// Create a copy of WebSourceInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dbid = null,Object? id = null,Object? name = null,Object? repo = null,Object? baseUrl = freezed,Object? version = null,Object? icon = null,Object? capabilities = null,}) {
  return _then(WebSourceInfo(
dbid: null == dbid ? _self.dbid : dbid // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,repo: null == repo ? _self.repo : repo // ignore: cast_nullable_to_non_nullable
as String,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as SupportedVersion,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as List<SourceIntents>,
  ));
}

}




/// @nodoc
mixin _$SourceBadge {

 String get label; String get textColor; String get backgroundColor;
/// Create a copy of SourceBadge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceBadgeCopyWith<SourceBadge> get copyWith => _$SourceBadgeCopyWithImpl<SourceBadge>(this as SourceBadge, _$identity);

  /// Serializes this SourceBadge to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceBadge;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceBadge&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.textColor, _this.textColor) || other.textColor == _this.textColor)&&(identical(other.backgroundColor, _this.backgroundColor) || other.backgroundColor == _this.backgroundColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceBadge;
  return Object.hash(runtimeType,_this.label,_this.textColor,_this.backgroundColor);
}

@override
String toString() {
  final _this = this as SourceBadge;
  return 'SourceBadge(label: ${_this.label}, textColor: ${_this.textColor}, backgroundColor: ${_this.backgroundColor})';
}


}

/// @nodoc
abstract mixin class $SourceBadgeCopyWith<$Res>  {
  factory $SourceBadgeCopyWith(SourceBadge value, $Res Function(SourceBadge) _then) = _$SourceBadgeCopyWithImpl;
@useResult
$Res call({
 String label, String textColor, String backgroundColor
});




}
/// @nodoc
class _$SourceBadgeCopyWithImpl<$Res>
    implements $SourceBadgeCopyWith<$Res> {
  _$SourceBadgeCopyWithImpl(this._self, this._then);

  final SourceBadge _self;
  final $Res Function(SourceBadge) _then;

/// Create a copy of SourceBadge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? textColor = null,Object? backgroundColor = null,}) {
  return _then(SourceBadge(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,textColor: null == textColor ? _self.textColor : textColor // ignore: cast_nullable_to_non_nullable
as String,backgroundColor: null == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SourceBadge implements SourceBadge {
  const _SourceBadge({required this.label, required this.textColor, required this.backgroundColor});
  factory _SourceBadge.fromJson(Map<String, dynamic> json) => _$SourceBadgeFromJson(json);

@override final  String label;
@override final  String textColor;
@override final  String backgroundColor;

/// Create a copy of SourceBadge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceBadgeCopyWith<_SourceBadge> get copyWith => __$SourceBadgeCopyWithImpl<_SourceBadge>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceBadgeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceBadge&&(identical(other.label, label) || other.label == label)&&(identical(other.textColor, textColor) || other.textColor == textColor)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,textColor,backgroundColor);
}

@override
String toString() {
    return 'SourceBadge(label: $label, textColor: $textColor, backgroundColor: $backgroundColor)';
}


}

/// @nodoc
abstract mixin class _$SourceBadgeCopyWith<$Res> implements $SourceBadgeCopyWith<$Res> {
  factory _$SourceBadgeCopyWith(_SourceBadge value, $Res Function(_SourceBadge) _then) = __$SourceBadgeCopyWithImpl;
@override @useResult
$Res call({
 String label, String textColor, String backgroundColor
});




}
/// @nodoc
class __$SourceBadgeCopyWithImpl<$Res>
    implements _$SourceBadgeCopyWith<$Res> {
  __$SourceBadgeCopyWithImpl(this._self, this._then);

  final _SourceBadge _self;
  final $Res Function(_SourceBadge) _then;

/// Create a copy of SourceBadge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? textColor = null,Object? backgroundColor = null,}) {
  return _then(_SourceBadge(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,textColor: null == textColor ? _self.textColor : textColor // ignore: cast_nullable_to_non_nullable
as String,backgroundColor: null == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SourceDeveloper {

 String get name; String? get website; String? get github;
/// Create a copy of SourceDeveloper
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceDeveloperCopyWith<SourceDeveloper> get copyWith => _$SourceDeveloperCopyWithImpl<SourceDeveloper>(this as SourceDeveloper, _$identity);

  /// Serializes this SourceDeveloper to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceDeveloper;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceDeveloper&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.website, _this.website) || other.website == _this.website)&&(identical(other.github, _this.github) || other.github == _this.github));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceDeveloper;
  return Object.hash(runtimeType,_this.name,_this.website,_this.github);
}

@override
String toString() {
  final _this = this as SourceDeveloper;
  return 'SourceDeveloper(name: ${_this.name}, website: ${_this.website}, github: ${_this.github})';
}


}

/// @nodoc
abstract mixin class $SourceDeveloperCopyWith<$Res>  {
  factory $SourceDeveloperCopyWith(SourceDeveloper value, $Res Function(SourceDeveloper) _then) = _$SourceDeveloperCopyWithImpl;
@useResult
$Res call({
 String name, String? website, String? github
});




}
/// @nodoc
class _$SourceDeveloperCopyWithImpl<$Res>
    implements $SourceDeveloperCopyWith<$Res> {
  _$SourceDeveloperCopyWithImpl(this._self, this._then);

  final SourceDeveloper _self;
  final $Res Function(SourceDeveloper) _then;

/// Create a copy of SourceDeveloper
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? website = freezed,Object? github = freezed,}) {
  return _then(SourceDeveloper(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SourceDeveloper implements SourceDeveloper {
  const _SourceDeveloper({required this.name, this.website, this.github});
  factory _SourceDeveloper.fromJson(Map<String, dynamic> json) => _$SourceDeveloperFromJson(json);

@override final  String name;
@override final  String? website;
@override final  String? github;

/// Create a copy of SourceDeveloper
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceDeveloperCopyWith<_SourceDeveloper> get copyWith => __$SourceDeveloperCopyWithImpl<_SourceDeveloper>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceDeveloperToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceDeveloper&&(identical(other.name, name) || other.name == name)&&(identical(other.website, website) || other.website == website)&&(identical(other.github, github) || other.github == github));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,website,github);
}

@override
String toString() {
    return 'SourceDeveloper(name: $name, website: $website, github: $github)';
}


}

/// @nodoc
abstract mixin class _$SourceDeveloperCopyWith<$Res> implements $SourceDeveloperCopyWith<$Res> {
  factory _$SourceDeveloperCopyWith(_SourceDeveloper value, $Res Function(_SourceDeveloper) _then) = __$SourceDeveloperCopyWithImpl;
@override @useResult
$Res call({
 String name, String? website, String? github
});




}
/// @nodoc
class __$SourceDeveloperCopyWithImpl<$Res>
    implements _$SourceDeveloperCopyWith<$Res> {
  __$SourceDeveloperCopyWithImpl(this._self, this._then);

  final _SourceDeveloper _self;
  final $Res Function(_SourceDeveloper) _then;

/// Create a copy of SourceDeveloper
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? website = freezed,Object? github = freezed,}) {
  return _then(_SourceDeveloper(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

SourceVersion _$SourceVersionFromJson(
  Map<String, dynamic> json
) {
    return SourceVersion09.fromJson(
      json
    );
}

/// @nodoc
mixin _$SourceVersion {

 String get id; String get name; String get description; String get version; String get icon; String? get language;@ContentRatingParser() ContentRating get contentRating; List<SourceBadge> get badges; List<SourceDeveloper> get developers;@SourceIntentOrListParser() List<SourceIntents> get capabilities;
/// Create a copy of SourceVersion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceVersionCopyWith<SourceVersion> get copyWith => _$SourceVersionCopyWithImpl<SourceVersion>(this as SourceVersion, _$identity);

  /// Serializes this SourceVersion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceVersion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceVersion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.contentRating, _this.contentRating) || other.contentRating == _this.contentRating)&&const DeepCollectionEquality().equals(other.badges, _this.badges)&&const DeepCollectionEquality().equals(other.developers, _this.developers)&&const DeepCollectionEquality().equals(other.capabilities, _this.capabilities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceVersion;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.version,_this.icon,_this.language,_this.contentRating,const DeepCollectionEquality().hash(_this.badges),const DeepCollectionEquality().hash(_this.developers),const DeepCollectionEquality().hash(_this.capabilities));
}

@override
String toString() {
  final _this = this as SourceVersion;
  return 'SourceVersion(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, version: ${_this.version}, icon: ${_this.icon}, language: ${_this.language}, contentRating: ${_this.contentRating}, badges: ${_this.badges}, developers: ${_this.developers}, capabilities: ${_this.capabilities})';
}


}

/// @nodoc
abstract mixin class $SourceVersionCopyWith<$Res>  {
  factory $SourceVersionCopyWith(SourceVersion value, $Res Function(SourceVersion) _then) = _$SourceVersionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String version, String icon, String? language,@ContentRatingParser() ContentRating contentRating, List<SourceBadge> badges, List<SourceDeveloper> developers,@SourceIntentOrListParser() List<SourceIntents> capabilities
});




}
/// @nodoc
class _$SourceVersionCopyWithImpl<$Res>
    implements $SourceVersionCopyWith<$Res> {
  _$SourceVersionCopyWithImpl(this._self, this._then);

  final SourceVersion _self;
  final $Res Function(SourceVersion) _then;

/// Create a copy of SourceVersion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? version = null,Object? icon = null,Object? language = freezed,Object? contentRating = null,Object? badges = null,Object? developers = null,Object? capabilities = null,}) {
  return _then(SourceVersion.zero_nine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,contentRating: null == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating,badges: null == badges ? _self.badges : badges // ignore: cast_nullable_to_non_nullable
as List<SourceBadge>,developers: null == developers ? _self.developers : developers // ignore: cast_nullable_to_non_nullable
as List<SourceDeveloper>,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as List<SourceIntents>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class SourceVersion09 implements SourceVersion {
  const SourceVersion09({required this.id, required this.name, required this.description, required this.version, required this.icon, this.language, @ContentRatingParser() required this.contentRating, required  List<SourceBadge> badges, required  List<SourceDeveloper> developers, @SourceIntentOrListParser() required  List<SourceIntents> capabilities}): _badges = badges,_developers = developers,_capabilities = capabilities;
  factory SourceVersion09.fromJson(Map<String, dynamic> json) => _$SourceVersion09FromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String version;
@override final  String icon;
@override final  String? language;
@override@ContentRatingParser() final  ContentRating contentRating;
 final  List<SourceBadge> _badges;
@override List<SourceBadge> get badges {
  if (_badges is EqualUnmodifiableListView) return _badges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_badges);
}

 final  List<SourceDeveloper> _developers;
@override List<SourceDeveloper> get developers {
  if (_developers is EqualUnmodifiableListView) return _developers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_developers);
}

 final  List<SourceIntents> _capabilities;
@override@SourceIntentOrListParser() List<SourceIntents> get capabilities {
  if (_capabilities is EqualUnmodifiableListView) return _capabilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capabilities);
}


/// Create a copy of SourceVersion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceVersion09CopyWith<SourceVersion09> get copyWith => _$SourceVersion09CopyWithImpl<SourceVersion09>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceVersion09ToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceVersion09&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.version, version) || other.version == version)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.language, language) || other.language == language)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating)&&const DeepCollectionEquality().equals(other.badges, _badges)&&const DeepCollectionEquality().equals(other.developers, _developers)&&const DeepCollectionEquality().equals(other.capabilities, _capabilities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,version,icon,language,contentRating,const DeepCollectionEquality().hash(_badges),const DeepCollectionEquality().hash(_developers),const DeepCollectionEquality().hash(_capabilities));
}

@override
String toString() {
    return 'SourceVersion.zero_nine(id: $id, name: $name, description: $description, version: $version, icon: $icon, language: $language, contentRating: $contentRating, badges: $badges, developers: $developers, capabilities: $capabilities)';
}


}

/// @nodoc
abstract mixin class $SourceVersion09CopyWith<$Res> implements $SourceVersionCopyWith<$Res> {
  factory $SourceVersion09CopyWith(SourceVersion09 value, $Res Function(SourceVersion09) _then) = _$SourceVersion09CopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String version, String icon, String? language,@ContentRatingParser() ContentRating contentRating, List<SourceBadge> badges, List<SourceDeveloper> developers,@SourceIntentOrListParser() List<SourceIntents> capabilities
});




}
/// @nodoc
class _$SourceVersion09CopyWithImpl<$Res>
    implements $SourceVersion09CopyWith<$Res> {
  _$SourceVersion09CopyWithImpl(this._self, this._then);

  final SourceVersion09 _self;
  final $Res Function(SourceVersion09) _then;

/// Create a copy of SourceVersion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? version = null,Object? icon = null,Object? language = freezed,Object? contentRating = null,Object? badges = null,Object? developers = null,Object? capabilities = null,}) {
  return _then(SourceVersion09(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,contentRating: null == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating,badges: null == badges ? _self._badges : badges // ignore: cast_nullable_to_non_nullable
as List<SourceBadge>,developers: null == developers ? _self._developers : developers // ignore: cast_nullable_to_non_nullable
as List<SourceDeveloper>,capabilities: null == capabilities ? _self._capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as List<SourceIntents>,
  ));
}


}


/// @nodoc
mixin _$BuiltWith {

 String get toolchain; String get types;
/// Create a copy of BuiltWith
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuiltWithCopyWith<BuiltWith> get copyWith => _$BuiltWithCopyWithImpl<BuiltWith>(this as BuiltWith, _$identity);

  /// Serializes this BuiltWith to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BuiltWith;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuiltWith&&(identical(other.toolchain, _this.toolchain) || other.toolchain == _this.toolchain)&&(identical(other.types, _this.types) || other.types == _this.types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BuiltWith;
  return Object.hash(runtimeType,_this.toolchain,_this.types);
}

@override
String toString() {
  final _this = this as BuiltWith;
  return 'BuiltWith(toolchain: ${_this.toolchain}, types: ${_this.types})';
}


}

/// @nodoc
abstract mixin class $BuiltWithCopyWith<$Res>  {
  factory $BuiltWithCopyWith(BuiltWith value, $Res Function(BuiltWith) _then) = _$BuiltWithCopyWithImpl;
@useResult
$Res call({
 String toolchain, String types
});




}
/// @nodoc
class _$BuiltWithCopyWithImpl<$Res>
    implements $BuiltWithCopyWith<$Res> {
  _$BuiltWithCopyWithImpl(this._self, this._then);

  final BuiltWith _self;
  final $Res Function(BuiltWith) _then;

/// Create a copy of BuiltWith
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toolchain = null,Object? types = null,}) {
  return _then(BuiltWith(
toolchain: null == toolchain ? _self.toolchain : toolchain // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _BuiltWith implements BuiltWith {
  const _BuiltWith({required this.toolchain, required this.types});
  factory _BuiltWith.fromJson(Map<String, dynamic> json) => _$BuiltWithFromJson(json);

@override final  String toolchain;
@override final  String types;

/// Create a copy of BuiltWith
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuiltWithCopyWith<_BuiltWith> get copyWith => __$BuiltWithCopyWithImpl<_BuiltWith>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BuiltWithToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuiltWith&&(identical(other.toolchain, toolchain) || other.toolchain == toolchain)&&(identical(other.types, types) || other.types == types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,toolchain,types);
}

@override
String toString() {
    return 'BuiltWith(toolchain: $toolchain, types: $types)';
}


}

/// @nodoc
abstract mixin class _$BuiltWithCopyWith<$Res> implements $BuiltWithCopyWith<$Res> {
  factory _$BuiltWithCopyWith(_BuiltWith value, $Res Function(_BuiltWith) _then) = __$BuiltWithCopyWithImpl;
@override @useResult
$Res call({
 String toolchain, String types
});




}
/// @nodoc
class __$BuiltWithCopyWithImpl<$Res>
    implements _$BuiltWithCopyWith<$Res> {
  __$BuiltWithCopyWithImpl(this._self, this._then);

  final _BuiltWith _self;
  final $Res Function(_BuiltWith) _then;

/// Create a copy of BuiltWith
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? toolchain = null,Object? types = null,}) {
  return _then(_BuiltWith(
toolchain: null == toolchain ? _self.toolchain : toolchain // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RepositoryDescription {

 String get name; String? get description;
/// Create a copy of RepositoryDescription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepositoryDescriptionCopyWith<RepositoryDescription> get copyWith => _$RepositoryDescriptionCopyWithImpl<RepositoryDescription>(this as RepositoryDescription, _$identity);

  /// Serializes this RepositoryDescription to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RepositoryDescription;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepositoryDescription&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RepositoryDescription;
  return Object.hash(runtimeType,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as RepositoryDescription;
  return 'RepositoryDescription(name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $RepositoryDescriptionCopyWith<$Res>  {
  factory $RepositoryDescriptionCopyWith(RepositoryDescription value, $Res Function(RepositoryDescription) _then) = _$RepositoryDescriptionCopyWithImpl;
@useResult
$Res call({
 String name, String? description
});




}
/// @nodoc
class _$RepositoryDescriptionCopyWithImpl<$Res>
    implements $RepositoryDescriptionCopyWith<$Res> {
  _$RepositoryDescriptionCopyWithImpl(this._self, this._then);

  final RepositoryDescription _self;
  final $Res Function(RepositoryDescription) _then;

/// Create a copy of RepositoryDescription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,}) {
  return _then(RepositoryDescription(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _RepositoryDescription implements RepositoryDescription {
  const _RepositoryDescription({required this.name, this.description});
  factory _RepositoryDescription.fromJson(Map<String, dynamic> json) => _$RepositoryDescriptionFromJson(json);

@override final  String name;
@override final  String? description;

/// Create a copy of RepositoryDescription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RepositoryDescriptionCopyWith<_RepositoryDescription> get copyWith => __$RepositoryDescriptionCopyWithImpl<_RepositoryDescription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RepositoryDescriptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RepositoryDescription&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description);
}

@override
String toString() {
    return 'RepositoryDescription(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$RepositoryDescriptionCopyWith<$Res> implements $RepositoryDescriptionCopyWith<$Res> {
  factory _$RepositoryDescriptionCopyWith(_RepositoryDescription value, $Res Function(_RepositoryDescription) _then) = __$RepositoryDescriptionCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description
});




}
/// @nodoc
class __$RepositoryDescriptionCopyWithImpl<$Res>
    implements _$RepositoryDescriptionCopyWith<$Res> {
  __$RepositoryDescriptionCopyWithImpl(this._self, this._then);

  final _RepositoryDescription _self;
  final $Res Function(_RepositoryDescription) _then;

/// Create a copy of RepositoryDescription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,}) {
  return _then(_RepositoryDescription(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Versioning {

 String get buildTime; List<dynamic> get sources; BuiltWith get builtWith; RepositoryDescription? get repository;
/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VersioningCopyWith<Versioning> get copyWith => _$VersioningCopyWithImpl<Versioning>(this as Versioning, _$identity);

  /// Serializes this Versioning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Versioning;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Versioning&&(identical(other.buildTime, _this.buildTime) || other.buildTime == _this.buildTime)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&(identical(other.builtWith, _this.builtWith) || other.builtWith == _this.builtWith)&&(identical(other.repository, _this.repository) || other.repository == _this.repository));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Versioning;
  return Object.hash(runtimeType,_this.buildTime,const DeepCollectionEquality().hash(_this.sources),_this.builtWith,_this.repository);
}

@override
String toString() {
  final _this = this as Versioning;
  return 'Versioning(buildTime: ${_this.buildTime}, sources: ${_this.sources}, builtWith: ${_this.builtWith}, repository: ${_this.repository})';
}


}

/// @nodoc
abstract mixin class $VersioningCopyWith<$Res>  {
  factory $VersioningCopyWith(Versioning value, $Res Function(Versioning) _then) = _$VersioningCopyWithImpl;
@useResult
$Res call({
 String buildTime, List<dynamic> sources, BuiltWith builtWith, RepositoryDescription? repository
});


$BuiltWithCopyWith<$Res> get builtWith;$RepositoryDescriptionCopyWith<$Res>? get repository;

}
/// @nodoc
class _$VersioningCopyWithImpl<$Res>
    implements $VersioningCopyWith<$Res> {
  _$VersioningCopyWithImpl(this._self, this._then);

  final Versioning _self;
  final $Res Function(Versioning) _then;

/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buildTime = null,Object? sources = null,Object? builtWith = null,Object? repository = freezed,}) {
  return _then(Versioning(
buildTime: null == buildTime ? _self.buildTime : buildTime // ignore: cast_nullable_to_non_nullable
as String,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<dynamic>,builtWith: null == builtWith ? _self.builtWith : builtWith // ignore: cast_nullable_to_non_nullable
as BuiltWith,repository: freezed == repository ? _self.repository : repository // ignore: cast_nullable_to_non_nullable
as RepositoryDescription?,
  ));
}
/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BuiltWithCopyWith<$Res> get builtWith {
  
  return $BuiltWithCopyWith<$Res>(_self.builtWith, (value) {
    return _then(_self.copyWith(builtWith: value));
  });
}/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RepositoryDescriptionCopyWith<$Res>? get repository {
    if (_self.repository == null) {
    return null;
  }

  return $RepositoryDescriptionCopyWith<$Res>(_self.repository!, (value) {
    return _then(_self.copyWith(repository: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Versioning implements Versioning {
  const _Versioning({required this.buildTime, required  List<dynamic> sources, required this.builtWith, this.repository}): _sources = sources;
  factory _Versioning.fromJson(Map<String, dynamic> json) => _$VersioningFromJson(json);

@override final  String buildTime;
 final  List<dynamic> _sources;
@override List<dynamic> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

@override final  BuiltWith builtWith;
@override final  RepositoryDescription? repository;

/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VersioningCopyWith<_Versioning> get copyWith => __$VersioningCopyWithImpl<_Versioning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VersioningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Versioning&&(identical(other.buildTime, buildTime) || other.buildTime == buildTime)&&const DeepCollectionEquality().equals(other.sources, _sources)&&(identical(other.builtWith, builtWith) || other.builtWith == builtWith)&&(identical(other.repository, repository) || other.repository == repository));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,buildTime,const DeepCollectionEquality().hash(_sources),builtWith,repository);
}

@override
String toString() {
    return 'Versioning(buildTime: $buildTime, sources: $sources, builtWith: $builtWith, repository: $repository)';
}


}

/// @nodoc
abstract mixin class _$VersioningCopyWith<$Res> implements $VersioningCopyWith<$Res> {
  factory _$VersioningCopyWith(_Versioning value, $Res Function(_Versioning) _then) = __$VersioningCopyWithImpl;
@override @useResult
$Res call({
 String buildTime, List<dynamic> sources, BuiltWith builtWith, RepositoryDescription? repository
});


@override $BuiltWithCopyWith<$Res> get builtWith;@override $RepositoryDescriptionCopyWith<$Res>? get repository;

}
/// @nodoc
class __$VersioningCopyWithImpl<$Res>
    implements _$VersioningCopyWith<$Res> {
  __$VersioningCopyWithImpl(this._self, this._then);

  final _Versioning _self;
  final $Res Function(_Versioning) _then;

/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buildTime = null,Object? sources = null,Object? builtWith = null,Object? repository = freezed,}) {
  return _then(_Versioning(
buildTime: null == buildTime ? _self.buildTime : buildTime // ignore: cast_nullable_to_non_nullable
as String,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<dynamic>,builtWith: null == builtWith ? _self.builtWith : builtWith // ignore: cast_nullable_to_non_nullable
as BuiltWith,repository: freezed == repository ? _self.repository : repository // ignore: cast_nullable_to_non_nullable
as RepositoryDescription?,
  ));
}

/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BuiltWithCopyWith<$Res> get builtWith {
  
  return $BuiltWithCopyWith<$Res>(_self.builtWith, (value) {
    return _then(_self.copyWith(builtWith: value));
  });
}/// Create a copy of Versioning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RepositoryDescriptionCopyWith<$Res>? get repository {
    if (_self.repository == null) {
    return null;
  }

  return $RepositoryDescriptionCopyWith<$Res>(_self.repository!, (value) {
    return _then(_self.copyWith(repository: value));
  });
}
}


/// @nodoc
mixin _$RepoInfo {


/// Create a copy of RepoInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepoInfoCopyWith<RepoInfo> get copyWith => _$RepoInfoCopyWithImpl<RepoInfo>(this as RepoInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RepoInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepoInfo&&(identical(other.dbid, _this.dbid) || other.dbid == _this.dbid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RepoInfo;
  return Object.hash(runtimeType,_this.dbid,_this.name,_this.url);
}

@override
String toString() {
  final _this = this as RepoInfo;
  return 'RepoInfo(dbid: ${_this.dbid}, name: ${_this.name}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $RepoInfoCopyWith<$Res>  {
  factory $RepoInfoCopyWith(RepoInfo value, $Res Function(RepoInfo) _then) = _$RepoInfoCopyWithImpl;
@useResult
$Res call({
 int dbid, String name, String url
});




}
/// @nodoc
class _$RepoInfoCopyWithImpl<$Res>
    implements $RepoInfoCopyWith<$Res> {
  _$RepoInfoCopyWithImpl(this._self, this._then);

  final RepoInfo _self;
  final $Res Function(RepoInfo) _then;

/// Create a copy of RepoInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dbid = null,Object? name = null,Object? url = null,}) {
  return _then(RepoInfo(
dbid: null == dbid ? _self.dbid : dbid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}




/// @nodoc
mixin _$RepoData {


/// Create a copy of RepoData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepoDataCopyWith<RepoData> get copyWith => _$RepoDataCopyWithImpl<RepoData>(this as RepoData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RepoData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepoData&&(identical(other.dbid, _this.dbid) || other.dbid == _this.dbid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RepoData;
  return Object.hash(runtimeType,_this.dbid,_this.name,_this.url,_this.version);
}

@override
String toString() {
  final _this = this as RepoData;
  return 'RepoData(dbid: ${_this.dbid}, name: ${_this.name}, url: ${_this.url}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $RepoDataCopyWith<$Res> implements $RepoInfoCopyWith<$Res> {
  factory $RepoDataCopyWith(RepoData value, $Res Function(RepoData) _then) = _$RepoDataCopyWithImpl;
@useResult
$Res call({
 int dbid, String name, String url, SupportedVersion version
});




}
/// @nodoc
class _$RepoDataCopyWithImpl<$Res>
    implements $RepoDataCopyWith<$Res> {
  _$RepoDataCopyWithImpl(this._self, this._then);

  final RepoData _self;
  final $Res Function(RepoData) _then;

/// Create a copy of RepoData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dbid = null,Object? name = null,Object? url = null,Object? version = null,}) {
  return _then(RepoData(
dbid: null == dbid ? _self.dbid : dbid // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as SupportedVersion,
  ));
}

}



OAuthResponseType _$OAuthResponseTypeFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'token':
          return OAuthTokenResponse.fromJson(
            json
          );
                case 'code':
          return OAuthCodeResponse.fromJson(
            json
          );
                case 'pkce':
          return OAuthPKCEResponse.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'OAuthResponseType',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$OAuthResponseType {



  /// Serializes this OAuthResponseType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OAuthResponseType);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OAuthResponseType()';
}


}

/// @nodoc
class $OAuthResponseTypeCopyWith<$Res>  {
$OAuthResponseTypeCopyWith(OAuthResponseType _, $Res Function(OAuthResponseType) __);
}



/// @nodoc
@JsonSerializable()

class OAuthTokenResponse implements OAuthResponseType {
  const OAuthTokenResponse({ String? $type}): $type = $type ?? 'token';
  factory OAuthTokenResponse.fromJson(Map<String, dynamic> json) => _$OAuthTokenResponseFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$OAuthTokenResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OAuthTokenResponse);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OAuthResponseType.token()';
}


}




/// @nodoc
@JsonSerializable()

class OAuthCodeResponse implements OAuthResponseType {
  const OAuthCodeResponse({required this.tokenEndpoint,  String? $type}): $type = $type ?? 'code';
  factory OAuthCodeResponse.fromJson(Map<String, dynamic> json) => _$OAuthCodeResponseFromJson(json);

 final  String tokenEndpoint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of OAuthResponseType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OAuthCodeResponseCopyWith<OAuthCodeResponse> get copyWith => _$OAuthCodeResponseCopyWithImpl<OAuthCodeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OAuthCodeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OAuthCodeResponse&&(identical(other.tokenEndpoint, tokenEndpoint) || other.tokenEndpoint == tokenEndpoint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tokenEndpoint);
}

@override
String toString() {
    return 'OAuthResponseType.code(tokenEndpoint: $tokenEndpoint)';
}


}

/// @nodoc
abstract mixin class $OAuthCodeResponseCopyWith<$Res> implements $OAuthResponseTypeCopyWith<$Res> {
  factory $OAuthCodeResponseCopyWith(OAuthCodeResponse value, $Res Function(OAuthCodeResponse) _then) = _$OAuthCodeResponseCopyWithImpl;
@useResult
$Res call({
 String tokenEndpoint
});




}
/// @nodoc
class _$OAuthCodeResponseCopyWithImpl<$Res>
    implements $OAuthCodeResponseCopyWith<$Res> {
  _$OAuthCodeResponseCopyWithImpl(this._self, this._then);

  final OAuthCodeResponse _self;
  final $Res Function(OAuthCodeResponse) _then;

/// Create a copy of OAuthResponseType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tokenEndpoint = null,}) {
  return _then(OAuthCodeResponse(
tokenEndpoint: null == tokenEndpoint ? _self.tokenEndpoint : tokenEndpoint // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class OAuthPKCEResponse implements OAuthResponseType {
  const OAuthPKCEResponse({required this.tokenEndpoint, required this.pkceCodeLength, required this.pkceCodeMethod, required this.formEncodeGrant,  String? $type}): $type = $type ?? 'pkce';
  factory OAuthPKCEResponse.fromJson(Map<String, dynamic> json) => _$OAuthPKCEResponseFromJson(json);

 final  String tokenEndpoint;
 final  num pkceCodeLength;
 final  String pkceCodeMethod;
 final  bool formEncodeGrant;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of OAuthResponseType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OAuthPKCEResponseCopyWith<OAuthPKCEResponse> get copyWith => _$OAuthPKCEResponseCopyWithImpl<OAuthPKCEResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OAuthPKCEResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OAuthPKCEResponse&&(identical(other.tokenEndpoint, tokenEndpoint) || other.tokenEndpoint == tokenEndpoint)&&(identical(other.pkceCodeLength, pkceCodeLength) || other.pkceCodeLength == pkceCodeLength)&&(identical(other.pkceCodeMethod, pkceCodeMethod) || other.pkceCodeMethod == pkceCodeMethod)&&(identical(other.formEncodeGrant, formEncodeGrant) || other.formEncodeGrant == formEncodeGrant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tokenEndpoint,pkceCodeLength,pkceCodeMethod,formEncodeGrant);
}

@override
String toString() {
    return 'OAuthResponseType.pkce(tokenEndpoint: $tokenEndpoint, pkceCodeLength: $pkceCodeLength, pkceCodeMethod: $pkceCodeMethod, formEncodeGrant: $formEncodeGrant)';
}


}

/// @nodoc
abstract mixin class $OAuthPKCEResponseCopyWith<$Res> implements $OAuthResponseTypeCopyWith<$Res> {
  factory $OAuthPKCEResponseCopyWith(OAuthPKCEResponse value, $Res Function(OAuthPKCEResponse) _then) = _$OAuthPKCEResponseCopyWithImpl;
@useResult
$Res call({
 String tokenEndpoint, num pkceCodeLength, String pkceCodeMethod, bool formEncodeGrant
});




}
/// @nodoc
class _$OAuthPKCEResponseCopyWithImpl<$Res>
    implements $OAuthPKCEResponseCopyWith<$Res> {
  _$OAuthPKCEResponseCopyWithImpl(this._self, this._then);

  final OAuthPKCEResponse _self;
  final $Res Function(OAuthPKCEResponse) _then;

/// Create a copy of OAuthResponseType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tokenEndpoint = null,Object? pkceCodeLength = null,Object? pkceCodeMethod = null,Object? formEncodeGrant = null,}) {
  return _then(OAuthPKCEResponse(
tokenEndpoint: null == tokenEndpoint ? _self.tokenEndpoint : tokenEndpoint // ignore: cast_nullable_to_non_nullable
as String,pkceCodeLength: null == pkceCodeLength ? _self.pkceCodeLength : pkceCodeLength // ignore: cast_nullable_to_non_nullable
as num,pkceCodeMethod: null == pkceCodeMethod ? _self.pkceCodeMethod : pkceCodeMethod // ignore: cast_nullable_to_non_nullable
as String,formEncodeGrant: null == formEncodeGrant ? _self.formEncodeGrant : formEncodeGrant // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SortingOption {

 String get id; String get label;
/// Create a copy of SortingOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingOptionCopyWith<SortingOption> get copyWith => _$SortingOptionCopyWithImpl<SortingOption>(this as SortingOption, _$identity);

  /// Serializes this SortingOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SortingOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SortingOption;
  return Object.hash(runtimeType,_this.id,_this.label);
}

@override
String toString() {
  final _this = this as SortingOption;
  return 'SortingOption(id: ${_this.id}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $SortingOptionCopyWith<$Res>  {
  factory $SortingOptionCopyWith(SortingOption value, $Res Function(SortingOption) _then) = _$SortingOptionCopyWithImpl;
@useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class _$SortingOptionCopyWithImpl<$Res>
    implements $SortingOptionCopyWith<$Res> {
  _$SortingOptionCopyWithImpl(this._self, this._then);

  final SortingOption _self;
  final $Res Function(SortingOption) _then;

/// Create a copy of SortingOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,}) {
  return _then(SortingOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SortingOption implements SortingOption {
  const _SortingOption({required this.id, required this.label});
  factory _SortingOption.fromJson(Map<String, dynamic> json) => _$SortingOptionFromJson(json);

@override final  String id;
@override final  String label;

/// Create a copy of SortingOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingOptionCopyWith<_SortingOption> get copyWith => __$SortingOptionCopyWithImpl<_SortingOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SortingOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingOption&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label);
}

@override
String toString() {
    return 'SortingOption(id: $id, label: $label)';
}


}

/// @nodoc
abstract mixin class _$SortingOptionCopyWith<$Res> implements $SortingOptionCopyWith<$Res> {
  factory _$SortingOptionCopyWith(_SortingOption value, $Res Function(_SortingOption) _then) = __$SortingOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class __$SortingOptionCopyWithImpl<$Res>
    implements _$SortingOptionCopyWith<$Res> {
  __$SortingOptionCopyWithImpl(this._self, this._then);

  final _SortingOption _self;
  final $Res Function(_SortingOption) _then;

/// Create a copy of SortingOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,}) {
  return _then(_SortingOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SearchQuery {

 String get title; dynamic get metadata;
/// Create a copy of SearchQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchQueryCopyWith<SearchQuery> get copyWith => _$SearchQueryCopyWithImpl<SearchQuery>(this as SearchQuery, _$identity);

  /// Serializes this SearchQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SearchQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchQuery&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SearchQuery;
  return Object.hash(runtimeType,_this.title,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as SearchQuery;
  return 'SearchQuery(title: ${_this.title}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $SearchQueryCopyWith<$Res>  {
  factory $SearchQueryCopyWith(SearchQuery value, $Res Function(SearchQuery) _then) = _$SearchQueryCopyWithImpl;
@useResult
$Res call({
 String title, dynamic metadata
});




}
/// @nodoc
class _$SearchQueryCopyWithImpl<$Res>
    implements $SearchQueryCopyWith<$Res> {
  _$SearchQueryCopyWithImpl(this._self, this._then);

  final SearchQuery _self;
  final $Res Function(SearchQuery) _then;

/// Create a copy of SearchQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? metadata = freezed,}) {
  return _then(SearchQuery(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SearchQuery extends SearchQuery {
  const _SearchQuery({required this.title, this.metadata}): super._();
  factory _SearchQuery.fromJson(Map<String, dynamic> json) => _$SearchQueryFromJson(json);

@override final  String title;
@override final  dynamic metadata;

/// Create a copy of SearchQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchQueryCopyWith<_SearchQuery> get copyWith => __$SearchQueryCopyWithImpl<_SearchQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchQuery&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.metadata, metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,const DeepCollectionEquality().hash(metadata));
}

@override
String toString() {
    return 'SearchQuery(title: $title, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$SearchQueryCopyWith<$Res> implements $SearchQueryCopyWith<$Res> {
  factory _$SearchQueryCopyWith(_SearchQuery value, $Res Function(_SearchQuery) _then) = __$SearchQueryCopyWithImpl;
@override @useResult
$Res call({
 String title, dynamic metadata
});




}
/// @nodoc
class __$SearchQueryCopyWithImpl<$Res>
    implements _$SearchQueryCopyWith<$Res> {
  __$SearchQueryCopyWithImpl(this._self, this._then);

  final _SearchQuery _self;
  final $Res Function(_SearchQuery) _then;

/// Create a copy of SearchQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? metadata = freezed,}) {
  return _then(_SearchQuery(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$SearchResultItem {

 String get mangaId; String get title; String? get subtitle; String get imageUrl; dynamic get metadata;
/// Create a copy of SearchResultItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultItemCopyWith<SearchResultItem> get copyWith => _$SearchResultItemCopyWithImpl<SearchResultItem>(this as SearchResultItem, _$identity);

  /// Serializes this SearchResultItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SearchResultItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultItem&&(identical(other.mangaId, _this.mangaId) || other.mangaId == _this.mangaId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SearchResultItem;
  return Object.hash(runtimeType,_this.mangaId,_this.title,_this.subtitle,_this.imageUrl,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as SearchResultItem;
  return 'SearchResultItem(mangaId: ${_this.mangaId}, title: ${_this.title}, subtitle: ${_this.subtitle}, imageUrl: ${_this.imageUrl}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $SearchResultItemCopyWith<$Res>  {
  factory $SearchResultItemCopyWith(SearchResultItem value, $Res Function(SearchResultItem) _then) = _$SearchResultItemCopyWithImpl;
@useResult
$Res call({
 String mangaId, String title, String? subtitle, String imageUrl, dynamic metadata
});




}
/// @nodoc
class _$SearchResultItemCopyWithImpl<$Res>
    implements $SearchResultItemCopyWith<$Res> {
  _$SearchResultItemCopyWithImpl(this._self, this._then);

  final SearchResultItem _self;
  final $Res Function(SearchResultItem) _then;

/// Create a copy of SearchResultItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mangaId = null,Object? title = null,Object? subtitle = freezed,Object? imageUrl = null,Object? metadata = freezed,}) {
  return _then(SearchResultItem(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _SearchResultItem implements SearchResultItem {
  const _SearchResultItem({required this.mangaId, required this.title, this.subtitle, required this.imageUrl, this.metadata});
  factory _SearchResultItem.fromJson(Map<String, dynamic> json) => _$SearchResultItemFromJson(json);

@override final  String mangaId;
@override final  String title;
@override final  String? subtitle;
@override final  String imageUrl;
@override final  dynamic metadata;

/// Create a copy of SearchResultItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultItemCopyWith<_SearchResultItem> get copyWith => __$SearchResultItemCopyWithImpl<_SearchResultItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultItem&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other.metadata, metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mangaId,title,subtitle,imageUrl,const DeepCollectionEquality().hash(metadata));
}

@override
String toString() {
    return 'SearchResultItem(mangaId: $mangaId, title: $title, subtitle: $subtitle, imageUrl: $imageUrl, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$SearchResultItemCopyWith<$Res> implements $SearchResultItemCopyWith<$Res> {
  factory _$SearchResultItemCopyWith(_SearchResultItem value, $Res Function(_SearchResultItem) _then) = __$SearchResultItemCopyWithImpl;
@override @useResult
$Res call({
 String mangaId, String title, String? subtitle, String imageUrl, dynamic metadata
});




}
/// @nodoc
class __$SearchResultItemCopyWithImpl<$Res>
    implements _$SearchResultItemCopyWith<$Res> {
  __$SearchResultItemCopyWithImpl(this._self, this._then);

  final _SearchResultItem _self;
  final $Res Function(_SearchResultItem) _then;

/// Create a copy of SearchResultItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mangaId = null,Object? title = null,Object? subtitle = freezed,Object? imageUrl = null,Object? metadata = freezed,}) {
  return _then(_SearchResultItem(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$PagedResults<T> {

 List<T> get items; dynamic get metadata;
/// Create a copy of PagedResults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagedResultsCopyWith<T, PagedResults<T>> get copyWith => _$PagedResultsCopyWithImpl<T, PagedResults<T>>(this as PagedResults<T>, _$identity);

  /// Serializes this PagedResults to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  final _this = this as PagedResults<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagedResults<T>&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PagedResults<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as PagedResults<T>;
  return 'PagedResults<$T>(items: ${_this.items}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $PagedResultsCopyWith<T,$Res>  {
  factory $PagedResultsCopyWith(PagedResults<T> value, $Res Function(PagedResults<T>) _then) = _$PagedResultsCopyWithImpl;
@useResult
$Res call({
 List<T> items, dynamic metadata
});




}
/// @nodoc
class _$PagedResultsCopyWithImpl<T,$Res>
    implements $PagedResultsCopyWith<T, $Res> {
  _$PagedResultsCopyWithImpl(this._self, this._then);

  final PagedResults<T> _self;
  final $Res Function(PagedResults<T>) _then;

/// Create a copy of PagedResults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? metadata = freezed,}) {
  return _then(PagedResults(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}



/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _PagedResults<T> implements PagedResults<T> {
   _PagedResults({required  List<T> items, this.metadata}): _items = items;
  factory _PagedResults.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$PagedResultsFromJson(json,fromJsonT);

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  dynamic metadata;

/// Create a copy of PagedResults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PagedResultsCopyWith<T, _PagedResults<T>> get copyWith => __$PagedResultsCopyWithImpl<T, _PagedResults<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$PagedResultsToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PagedResults<T>&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.metadata, metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(metadata));
}

@override
String toString() {
    return 'PagedResults<$T>(items: $items, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$PagedResultsCopyWith<T,$Res> implements $PagedResultsCopyWith<T, $Res> {
  factory _$PagedResultsCopyWith(_PagedResults<T> value, $Res Function(_PagedResults<T>) _then) = __$PagedResultsCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, dynamic metadata
});




}
/// @nodoc
class __$PagedResultsCopyWithImpl<T,$Res>
    implements _$PagedResultsCopyWith<T, $Res> {
  __$PagedResultsCopyWithImpl(this._self, this._then);

  final _PagedResults<T> _self;
  final $Res Function(_PagedResults<T>) _then;

/// Create a copy of PagedResults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? metadata = freezed,}) {
  return _then(_PagedResults<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$SourceManga {

 String get mangaId; MangaInfo get mangaInfo;
/// Create a copy of SourceManga
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<SourceManga> get copyWith => _$SourceMangaCopyWithImpl<SourceManga>(this as SourceManga, _$identity);

  /// Serializes this SourceManga to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceManga;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceManga&&(identical(other.mangaId, _this.mangaId) || other.mangaId == _this.mangaId)&&(identical(other.mangaInfo, _this.mangaInfo) || other.mangaInfo == _this.mangaInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceManga;
  return Object.hash(runtimeType,_this.mangaId,_this.mangaInfo);
}

@override
String toString() {
  final _this = this as SourceManga;
  return 'SourceManga(mangaId: ${_this.mangaId}, mangaInfo: ${_this.mangaInfo})';
}


}

/// @nodoc
abstract mixin class $SourceMangaCopyWith<$Res>  {
  factory $SourceMangaCopyWith(SourceManga value, $Res Function(SourceManga) _then) = _$SourceMangaCopyWithImpl;
@useResult
$Res call({
 String mangaId, MangaInfo mangaInfo
});


$MangaInfoCopyWith<$Res> get mangaInfo;

}
/// @nodoc
class _$SourceMangaCopyWithImpl<$Res>
    implements $SourceMangaCopyWith<$Res> {
  _$SourceMangaCopyWithImpl(this._self, this._then);

  final SourceManga _self;
  final $Res Function(SourceManga) _then;

/// Create a copy of SourceManga
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mangaId = null,Object? mangaInfo = null,}) {
  return _then(SourceManga(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,mangaInfo: null == mangaInfo ? _self.mangaInfo : mangaInfo // ignore: cast_nullable_to_non_nullable
as MangaInfo,
  ));
}
/// Create a copy of SourceManga
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaInfoCopyWith<$Res> get mangaInfo {
  
  return $MangaInfoCopyWith<$Res>(_self.mangaInfo, (value) {
    return _then(_self.copyWith(mangaInfo: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _SourceManga implements SourceManga {
  const _SourceManga({required this.mangaId, required this.mangaInfo});
  factory _SourceManga.fromJson(Map<String, dynamic> json) => _$SourceMangaFromJson(json);

@override final  String mangaId;
@override final  MangaInfo mangaInfo;

/// Create a copy of SourceManga
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceMangaCopyWith<_SourceManga> get copyWith => __$SourceMangaCopyWithImpl<_SourceManga>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceMangaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceManga&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.mangaInfo, mangaInfo) || other.mangaInfo == mangaInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mangaId,mangaInfo);
}

@override
String toString() {
    return 'SourceManga(mangaId: $mangaId, mangaInfo: $mangaInfo)';
}


}

/// @nodoc
abstract mixin class _$SourceMangaCopyWith<$Res> implements $SourceMangaCopyWith<$Res> {
  factory _$SourceMangaCopyWith(_SourceManga value, $Res Function(_SourceManga) _then) = __$SourceMangaCopyWithImpl;
@override @useResult
$Res call({
 String mangaId, MangaInfo mangaInfo
});


@override $MangaInfoCopyWith<$Res> get mangaInfo;

}
/// @nodoc
class __$SourceMangaCopyWithImpl<$Res>
    implements _$SourceMangaCopyWith<$Res> {
  __$SourceMangaCopyWithImpl(this._self, this._then);

  final _SourceManga _self;
  final $Res Function(_SourceManga) _then;

/// Create a copy of SourceManga
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mangaId = null,Object? mangaInfo = null,}) {
  return _then(_SourceManga(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,mangaInfo: null == mangaInfo ? _self.mangaInfo : mangaInfo // ignore: cast_nullable_to_non_nullable
as MangaInfo,
  ));
}

/// Create a copy of SourceManga
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaInfoCopyWith<$Res> get mangaInfo {
  
  return $MangaInfoCopyWith<$Res>(_self.mangaInfo, (value) {
    return _then(_self.copyWith(mangaInfo: value));
  });
}
}


/// @nodoc
mixin _$MangaInfo {

 String get thumbnailUrl; String get synopsis; String get primaryTitle; List<String> get secondaryTitles;@ContentRatingParser() ContentRating get contentRating; MangaContentType? get contentType;/// The reader opens the title as a vertical long strip.
 bool? get isWebtoon; String? get status; String? get artist; String? get author; String? get bannerUrl; num? get rating; List<TagSection>? get tagGroups; List<String>? get artworkUrls; Map<String, String>? get additionalInfo;/// Extra title-page sections, in order.
 List<MangaInfoExtra>? get extras; String? get shareUrl;
/// Create a copy of MangaInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaInfoCopyWith<MangaInfo> get copyWith => _$MangaInfoCopyWithImpl<MangaInfo>(this as MangaInfo, _$identity);

  /// Serializes this MangaInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MangaInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfo&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.synopsis, _this.synopsis) || other.synopsis == _this.synopsis)&&(identical(other.primaryTitle, _this.primaryTitle) || other.primaryTitle == _this.primaryTitle)&&const DeepCollectionEquality().equals(other.secondaryTitles, _this.secondaryTitles)&&(identical(other.contentRating, _this.contentRating) || other.contentRating == _this.contentRating)&&(identical(other.contentType, _this.contentType) || other.contentType == _this.contentType)&&(identical(other.isWebtoon, _this.isWebtoon) || other.isWebtoon == _this.isWebtoon)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.artist, _this.artist) || other.artist == _this.artist)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.bannerUrl, _this.bannerUrl) || other.bannerUrl == _this.bannerUrl)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&const DeepCollectionEquality().equals(other.tagGroups, _this.tagGroups)&&const DeepCollectionEquality().equals(other.artworkUrls, _this.artworkUrls)&&const DeepCollectionEquality().equals(other.additionalInfo, _this.additionalInfo)&&const DeepCollectionEquality().equals(other.extras, _this.extras)&&(identical(other.shareUrl, _this.shareUrl) || other.shareUrl == _this.shareUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MangaInfo;
  return Object.hash(runtimeType,_this.thumbnailUrl,_this.synopsis,_this.primaryTitle,const DeepCollectionEquality().hash(_this.secondaryTitles),_this.contentRating,_this.contentType,_this.isWebtoon,_this.status,_this.artist,_this.author,_this.bannerUrl,_this.rating,const DeepCollectionEquality().hash(_this.tagGroups),const DeepCollectionEquality().hash(_this.artworkUrls),const DeepCollectionEquality().hash(_this.additionalInfo),const DeepCollectionEquality().hash(_this.extras),_this.shareUrl);
}

@override
String toString() {
  final _this = this as MangaInfo;
  return 'MangaInfo(thumbnailUrl: ${_this.thumbnailUrl}, synopsis: ${_this.synopsis}, primaryTitle: ${_this.primaryTitle}, secondaryTitles: ${_this.secondaryTitles}, contentRating: ${_this.contentRating}, contentType: ${_this.contentType}, isWebtoon: ${_this.isWebtoon}, status: ${_this.status}, artist: ${_this.artist}, author: ${_this.author}, bannerUrl: ${_this.bannerUrl}, rating: ${_this.rating}, tagGroups: ${_this.tagGroups}, artworkUrls: ${_this.artworkUrls}, additionalInfo: ${_this.additionalInfo}, extras: ${_this.extras}, shareUrl: ${_this.shareUrl})';
}


}

/// @nodoc
abstract mixin class $MangaInfoCopyWith<$Res>  {
  factory $MangaInfoCopyWith(MangaInfo value, $Res Function(MangaInfo) _then) = _$MangaInfoCopyWithImpl;
@useResult
$Res call({
 String thumbnailUrl, String synopsis, String primaryTitle, List<String> secondaryTitles,@ContentRatingParser() ContentRating contentRating, MangaContentType? contentType, bool? isWebtoon, String? status, String? artist, String? author, String? bannerUrl, num? rating, List<TagSection>? tagGroups, List<String>? artworkUrls, Map<String, String>? additionalInfo, List<MangaInfoExtra>? extras, String? shareUrl
});




}
/// @nodoc
class _$MangaInfoCopyWithImpl<$Res>
    implements $MangaInfoCopyWith<$Res> {
  _$MangaInfoCopyWithImpl(this._self, this._then);

  final MangaInfo _self;
  final $Res Function(MangaInfo) _then;

/// Create a copy of MangaInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? thumbnailUrl = null,Object? synopsis = null,Object? primaryTitle = null,Object? secondaryTitles = null,Object? contentRating = null,Object? contentType = freezed,Object? isWebtoon = freezed,Object? status = freezed,Object? artist = freezed,Object? author = freezed,Object? bannerUrl = freezed,Object? rating = freezed,Object? tagGroups = freezed,Object? artworkUrls = freezed,Object? additionalInfo = freezed,Object? extras = freezed,Object? shareUrl = freezed,}) {
  return _then(MangaInfo(
thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,synopsis: null == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String,primaryTitle: null == primaryTitle ? _self.primaryTitle : primaryTitle // ignore: cast_nullable_to_non_nullable
as String,secondaryTitles: null == secondaryTitles ? _self.secondaryTitles : secondaryTitles // ignore: cast_nullable_to_non_nullable
as List<String>,contentRating: null == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as MangaContentType?,isWebtoon: freezed == isWebtoon ? _self.isWebtoon : isWebtoon // ignore: cast_nullable_to_non_nullable
as bool?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,artist: freezed == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,bannerUrl: freezed == bannerUrl ? _self.bannerUrl : bannerUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as num?,tagGroups: freezed == tagGroups ? _self.tagGroups : tagGroups // ignore: cast_nullable_to_non_nullable
as List<TagSection>?,artworkUrls: freezed == artworkUrls ? _self.artworkUrls : artworkUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,additionalInfo: freezed == additionalInfo ? _self.additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,extras: freezed == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as List<MangaInfoExtra>?,shareUrl: freezed == shareUrl ? _self.shareUrl : shareUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _MangaInfo implements MangaInfo {
  const _MangaInfo({required this.thumbnailUrl, required this.synopsis, required this.primaryTitle, required  List<String> secondaryTitles, @ContentRatingParser() required this.contentRating, this.contentType, this.isWebtoon, this.status, this.artist, this.author, this.bannerUrl, this.rating,  List<TagSection>? tagGroups,  List<String>? artworkUrls,  Map<String, String>? additionalInfo,  List<MangaInfoExtra>? extras, this.shareUrl}): _secondaryTitles = secondaryTitles,_tagGroups = tagGroups,_artworkUrls = artworkUrls,_additionalInfo = additionalInfo,_extras = extras;
  factory _MangaInfo.fromJson(Map<String, dynamic> json) => _$MangaInfoFromJson(json);

@override final  String thumbnailUrl;
@override final  String synopsis;
@override final  String primaryTitle;
 final  List<String> _secondaryTitles;
@override List<String> get secondaryTitles {
  if (_secondaryTitles is EqualUnmodifiableListView) return _secondaryTitles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secondaryTitles);
}

@override@ContentRatingParser() final  ContentRating contentRating;
@override final  MangaContentType? contentType;
/// The reader opens the title as a vertical long strip.
@override final  bool? isWebtoon;
@override final  String? status;
@override final  String? artist;
@override final  String? author;
@override final  String? bannerUrl;
@override final  num? rating;
 final  List<TagSection>? _tagGroups;
@override List<TagSection>? get tagGroups {
  final value = _tagGroups;
  if (value == null) return null;
  if (_tagGroups is EqualUnmodifiableListView) return _tagGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _artworkUrls;
@override List<String>? get artworkUrls {
  final value = _artworkUrls;
  if (value == null) return null;
  if (_artworkUrls is EqualUnmodifiableListView) return _artworkUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  Map<String, String>? _additionalInfo;
@override Map<String, String>? get additionalInfo {
  final value = _additionalInfo;
  if (value == null) return null;
  if (_additionalInfo is EqualUnmodifiableMapView) return _additionalInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Extra title-page sections, in order.
 final  List<MangaInfoExtra>? _extras;
/// Extra title-page sections, in order.
@override List<MangaInfoExtra>? get extras {
  final value = _extras;
  if (value == null) return null;
  if (_extras is EqualUnmodifiableListView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? shareUrl;

/// Create a copy of MangaInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaInfoCopyWith<_MangaInfo> get copyWith => __$MangaInfoCopyWithImpl<_MangaInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaInfo&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.synopsis, synopsis) || other.synopsis == synopsis)&&(identical(other.primaryTitle, primaryTitle) || other.primaryTitle == primaryTitle)&&const DeepCollectionEquality().equals(other.secondaryTitles, _secondaryTitles)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.isWebtoon, isWebtoon) || other.isWebtoon == isWebtoon)&&(identical(other.status, status) || other.status == status)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.author, author) || other.author == author)&&(identical(other.bannerUrl, bannerUrl) || other.bannerUrl == bannerUrl)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other.tagGroups, _tagGroups)&&const DeepCollectionEquality().equals(other.artworkUrls, _artworkUrls)&&const DeepCollectionEquality().equals(other.additionalInfo, _additionalInfo)&&const DeepCollectionEquality().equals(other.extras, _extras)&&(identical(other.shareUrl, shareUrl) || other.shareUrl == shareUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,thumbnailUrl,synopsis,primaryTitle,const DeepCollectionEquality().hash(_secondaryTitles),contentRating,contentType,isWebtoon,status,artist,author,bannerUrl,rating,const DeepCollectionEquality().hash(_tagGroups),const DeepCollectionEquality().hash(_artworkUrls),const DeepCollectionEquality().hash(_additionalInfo),const DeepCollectionEquality().hash(_extras),shareUrl);
}

@override
String toString() {
    return 'MangaInfo(thumbnailUrl: $thumbnailUrl, synopsis: $synopsis, primaryTitle: $primaryTitle, secondaryTitles: $secondaryTitles, contentRating: $contentRating, contentType: $contentType, isWebtoon: $isWebtoon, status: $status, artist: $artist, author: $author, bannerUrl: $bannerUrl, rating: $rating, tagGroups: $tagGroups, artworkUrls: $artworkUrls, additionalInfo: $additionalInfo, extras: $extras, shareUrl: $shareUrl)';
}


}

/// @nodoc
abstract mixin class _$MangaInfoCopyWith<$Res> implements $MangaInfoCopyWith<$Res> {
  factory _$MangaInfoCopyWith(_MangaInfo value, $Res Function(_MangaInfo) _then) = __$MangaInfoCopyWithImpl;
@override @useResult
$Res call({
 String thumbnailUrl, String synopsis, String primaryTitle, List<String> secondaryTitles,@ContentRatingParser() ContentRating contentRating, MangaContentType? contentType, bool? isWebtoon, String? status, String? artist, String? author, String? bannerUrl, num? rating, List<TagSection>? tagGroups, List<String>? artworkUrls, Map<String, String>? additionalInfo, List<MangaInfoExtra>? extras, String? shareUrl
});




}
/// @nodoc
class __$MangaInfoCopyWithImpl<$Res>
    implements _$MangaInfoCopyWith<$Res> {
  __$MangaInfoCopyWithImpl(this._self, this._then);

  final _MangaInfo _self;
  final $Res Function(_MangaInfo) _then;

/// Create a copy of MangaInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? thumbnailUrl = null,Object? synopsis = null,Object? primaryTitle = null,Object? secondaryTitles = null,Object? contentRating = null,Object? contentType = freezed,Object? isWebtoon = freezed,Object? status = freezed,Object? artist = freezed,Object? author = freezed,Object? bannerUrl = freezed,Object? rating = freezed,Object? tagGroups = freezed,Object? artworkUrls = freezed,Object? additionalInfo = freezed,Object? extras = freezed,Object? shareUrl = freezed,}) {
  return _then(_MangaInfo(
thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,synopsis: null == synopsis ? _self.synopsis : synopsis // ignore: cast_nullable_to_non_nullable
as String,primaryTitle: null == primaryTitle ? _self.primaryTitle : primaryTitle // ignore: cast_nullable_to_non_nullable
as String,secondaryTitles: null == secondaryTitles ? _self._secondaryTitles : secondaryTitles // ignore: cast_nullable_to_non_nullable
as List<String>,contentRating: null == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating,contentType: freezed == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as MangaContentType?,isWebtoon: freezed == isWebtoon ? _self.isWebtoon : isWebtoon // ignore: cast_nullable_to_non_nullable
as bool?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,artist: freezed == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,bannerUrl: freezed == bannerUrl ? _self.bannerUrl : bannerUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as num?,tagGroups: freezed == tagGroups ? _self._tagGroups : tagGroups // ignore: cast_nullable_to_non_nullable
as List<TagSection>?,artworkUrls: freezed == artworkUrls ? _self._artworkUrls : artworkUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,additionalInfo: freezed == additionalInfo ? _self._additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,extras: freezed == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as List<MangaInfoExtra>?,shareUrl: freezed == shareUrl ? _self.shareUrl : shareUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

MangaInfoExtra _$MangaInfoExtraFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'relation':
          return MangaInfoRelationSection.fromJson(
            json
          );
                case 'staff':
          return MangaInfoStaffSection.fromJson(
            json
          );
        
          default:
            return MangaInfoUnsupportedExtra.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$MangaInfoExtra {



  /// Serializes this MangaInfoExtra to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoExtra);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MangaInfoExtra()';
}


}

/// @nodoc
class $MangaInfoExtraCopyWith<$Res>  {
$MangaInfoExtraCopyWith(MangaInfoExtra _, $Res Function(MangaInfoExtra) __);
}



/// @nodoc
@JsonSerializable()

class MangaInfoRelationSection implements MangaInfoExtra {
  const MangaInfoRelationSection({required this.id, required this.title, required  List<MangaInfoRelationItem> items,  String? $type}): _items = items,$type = $type ?? 'relation';
  factory MangaInfoRelationSection.fromJson(Map<String, dynamic> json) => _$MangaInfoRelationSectionFromJson(json);

 final  String id;
 final  String title;
 final  List<MangaInfoRelationItem> _items;
 List<MangaInfoRelationItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of MangaInfoExtra
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaInfoRelationSectionCopyWith<MangaInfoRelationSection> get copyWith => _$MangaInfoRelationSectionCopyWithImpl<MangaInfoRelationSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaInfoRelationSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoRelationSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'MangaInfoExtra.relation(id: $id, title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class $MangaInfoRelationSectionCopyWith<$Res> implements $MangaInfoExtraCopyWith<$Res> {
  factory $MangaInfoRelationSectionCopyWith(MangaInfoRelationSection value, $Res Function(MangaInfoRelationSection) _then) = _$MangaInfoRelationSectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<MangaInfoRelationItem> items
});




}
/// @nodoc
class _$MangaInfoRelationSectionCopyWithImpl<$Res>
    implements $MangaInfoRelationSectionCopyWith<$Res> {
  _$MangaInfoRelationSectionCopyWithImpl(this._self, this._then);

  final MangaInfoRelationSection _self;
  final $Res Function(MangaInfoRelationSection) _then;

/// Create a copy of MangaInfoExtra
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? items = null,}) {
  return _then(MangaInfoRelationSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MangaInfoRelationItem>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MangaInfoStaffSection implements MangaInfoExtra {
  const MangaInfoStaffSection({required this.id, required this.title, required  List<MangaInfoStaffItem> items,  String? $type}): _items = items,$type = $type ?? 'staff';
  factory MangaInfoStaffSection.fromJson(Map<String, dynamic> json) => _$MangaInfoStaffSectionFromJson(json);

 final  String id;
 final  String title;
 final  List<MangaInfoStaffItem> _items;
 List<MangaInfoStaffItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of MangaInfoExtra
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaInfoStaffSectionCopyWith<MangaInfoStaffSection> get copyWith => _$MangaInfoStaffSectionCopyWithImpl<MangaInfoStaffSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaInfoStaffSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoStaffSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'MangaInfoExtra.staff(id: $id, title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class $MangaInfoStaffSectionCopyWith<$Res> implements $MangaInfoExtraCopyWith<$Res> {
  factory $MangaInfoStaffSectionCopyWith(MangaInfoStaffSection value, $Res Function(MangaInfoStaffSection) _then) = _$MangaInfoStaffSectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<MangaInfoStaffItem> items
});




}
/// @nodoc
class _$MangaInfoStaffSectionCopyWithImpl<$Res>
    implements $MangaInfoStaffSectionCopyWith<$Res> {
  _$MangaInfoStaffSectionCopyWithImpl(this._self, this._then);

  final MangaInfoStaffSection _self;
  final $Res Function(MangaInfoStaffSection) _then;

/// Create a copy of MangaInfoExtra
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? items = null,}) {
  return _then(MangaInfoStaffSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MangaInfoStaffItem>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MangaInfoUnsupportedExtra implements MangaInfoExtra {
  const MangaInfoUnsupportedExtra({ String? $type}): $type = $type ?? 'unsupported';
  factory MangaInfoUnsupportedExtra.fromJson(Map<String, dynamic> json) => _$MangaInfoUnsupportedExtraFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MangaInfoUnsupportedExtraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoUnsupportedExtra);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MangaInfoExtra.unsupported()';
}


}





/// @nodoc
mixin _$MangaInfoRelationItem {

/// The related title's mangaId.
 String get id; String get imageUrl; String get title; String? get subtitle;
/// Create a copy of MangaInfoRelationItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaInfoRelationItemCopyWith<MangaInfoRelationItem> get copyWith => _$MangaInfoRelationItemCopyWithImpl<MangaInfoRelationItem>(this as MangaInfoRelationItem, _$identity);

  /// Serializes this MangaInfoRelationItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MangaInfoRelationItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoRelationItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MangaInfoRelationItem;
  return Object.hash(runtimeType,_this.id,_this.imageUrl,_this.title,_this.subtitle);
}

@override
String toString() {
  final _this = this as MangaInfoRelationItem;
  return 'MangaInfoRelationItem(id: ${_this.id}, imageUrl: ${_this.imageUrl}, title: ${_this.title}, subtitle: ${_this.subtitle})';
}


}

/// @nodoc
abstract mixin class $MangaInfoRelationItemCopyWith<$Res>  {
  factory $MangaInfoRelationItemCopyWith(MangaInfoRelationItem value, $Res Function(MangaInfoRelationItem) _then) = _$MangaInfoRelationItemCopyWithImpl;
@useResult
$Res call({
 String id, String imageUrl, String title, String? subtitle
});




}
/// @nodoc
class _$MangaInfoRelationItemCopyWithImpl<$Res>
    implements $MangaInfoRelationItemCopyWith<$Res> {
  _$MangaInfoRelationItemCopyWithImpl(this._self, this._then);

  final MangaInfoRelationItem _self;
  final $Res Function(MangaInfoRelationItem) _then;

/// Create a copy of MangaInfoRelationItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,}) {
  return _then(MangaInfoRelationItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _MangaInfoRelationItem implements MangaInfoRelationItem {
  const _MangaInfoRelationItem({required this.id, required this.imageUrl, required this.title, this.subtitle});
  factory _MangaInfoRelationItem.fromJson(Map<String, dynamic> json) => _$MangaInfoRelationItemFromJson(json);

/// The related title's mangaId.
@override final  String id;
@override final  String imageUrl;
@override final  String title;
@override final  String? subtitle;

/// Create a copy of MangaInfoRelationItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaInfoRelationItemCopyWith<_MangaInfoRelationItem> get copyWith => __$MangaInfoRelationItemCopyWithImpl<_MangaInfoRelationItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaInfoRelationItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaInfoRelationItem&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,imageUrl,title,subtitle);
}

@override
String toString() {
    return 'MangaInfoRelationItem(id: $id, imageUrl: $imageUrl, title: $title, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$MangaInfoRelationItemCopyWith<$Res> implements $MangaInfoRelationItemCopyWith<$Res> {
  factory _$MangaInfoRelationItemCopyWith(_MangaInfoRelationItem value, $Res Function(_MangaInfoRelationItem) _then) = __$MangaInfoRelationItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String imageUrl, String title, String? subtitle
});




}
/// @nodoc
class __$MangaInfoRelationItemCopyWithImpl<$Res>
    implements _$MangaInfoRelationItemCopyWith<$Res> {
  __$MangaInfoRelationItemCopyWithImpl(this._self, this._then);

  final _MangaInfoRelationItem _self;
  final $Res Function(_MangaInfoRelationItem) _then;

/// Create a copy of MangaInfoRelationItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,}) {
  return _then(_MangaInfoRelationItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MangaInfoStaffItem {

/// The value the section's search filter is set to when tapped.
 String get id; MangaInfoPerson get staff; MangaInfoPerson? get character;
/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaInfoStaffItemCopyWith<MangaInfoStaffItem> get copyWith => _$MangaInfoStaffItemCopyWithImpl<MangaInfoStaffItem>(this as MangaInfoStaffItem, _$identity);

  /// Serializes this MangaInfoStaffItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MangaInfoStaffItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoStaffItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.staff, _this.staff) || other.staff == _this.staff)&&(identical(other.character, _this.character) || other.character == _this.character));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MangaInfoStaffItem;
  return Object.hash(runtimeType,_this.id,_this.staff,_this.character);
}

@override
String toString() {
  final _this = this as MangaInfoStaffItem;
  return 'MangaInfoStaffItem(id: ${_this.id}, staff: ${_this.staff}, character: ${_this.character})';
}


}

/// @nodoc
abstract mixin class $MangaInfoStaffItemCopyWith<$Res>  {
  factory $MangaInfoStaffItemCopyWith(MangaInfoStaffItem value, $Res Function(MangaInfoStaffItem) _then) = _$MangaInfoStaffItemCopyWithImpl;
@useResult
$Res call({
 String id, MangaInfoPerson staff, MangaInfoPerson? character
});


$MangaInfoPersonCopyWith<$Res> get staff;$MangaInfoPersonCopyWith<$Res>? get character;

}
/// @nodoc
class _$MangaInfoStaffItemCopyWithImpl<$Res>
    implements $MangaInfoStaffItemCopyWith<$Res> {
  _$MangaInfoStaffItemCopyWithImpl(this._self, this._then);

  final MangaInfoStaffItem _self;
  final $Res Function(MangaInfoStaffItem) _then;

/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? staff = null,Object? character = freezed,}) {
  return _then(MangaInfoStaffItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as MangaInfoPerson,character: freezed == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as MangaInfoPerson?,
  ));
}
/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaInfoPersonCopyWith<$Res> get staff {
  
  return $MangaInfoPersonCopyWith<$Res>(_self.staff, (value) {
    return _then(_self.copyWith(staff: value));
  });
}/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaInfoPersonCopyWith<$Res>? get character {
    if (_self.character == null) {
    return null;
  }

  return $MangaInfoPersonCopyWith<$Res>(_self.character!, (value) {
    return _then(_self.copyWith(character: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _MangaInfoStaffItem implements MangaInfoStaffItem {
  const _MangaInfoStaffItem({required this.id, required this.staff, this.character});
  factory _MangaInfoStaffItem.fromJson(Map<String, dynamic> json) => _$MangaInfoStaffItemFromJson(json);

/// The value the section's search filter is set to when tapped.
@override final  String id;
@override final  MangaInfoPerson staff;
@override final  MangaInfoPerson? character;

/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaInfoStaffItemCopyWith<_MangaInfoStaffItem> get copyWith => __$MangaInfoStaffItemCopyWithImpl<_MangaInfoStaffItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaInfoStaffItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaInfoStaffItem&&(identical(other.id, id) || other.id == id)&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.character, character) || other.character == character));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,staff,character);
}

@override
String toString() {
    return 'MangaInfoStaffItem(id: $id, staff: $staff, character: $character)';
}


}

/// @nodoc
abstract mixin class _$MangaInfoStaffItemCopyWith<$Res> implements $MangaInfoStaffItemCopyWith<$Res> {
  factory _$MangaInfoStaffItemCopyWith(_MangaInfoStaffItem value, $Res Function(_MangaInfoStaffItem) _then) = __$MangaInfoStaffItemCopyWithImpl;
@override @useResult
$Res call({
 String id, MangaInfoPerson staff, MangaInfoPerson? character
});


@override $MangaInfoPersonCopyWith<$Res> get staff;@override $MangaInfoPersonCopyWith<$Res>? get character;

}
/// @nodoc
class __$MangaInfoStaffItemCopyWithImpl<$Res>
    implements _$MangaInfoStaffItemCopyWith<$Res> {
  __$MangaInfoStaffItemCopyWithImpl(this._self, this._then);

  final _MangaInfoStaffItem _self;
  final $Res Function(_MangaInfoStaffItem) _then;

/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? staff = null,Object? character = freezed,}) {
  return _then(_MangaInfoStaffItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as MangaInfoPerson,character: freezed == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as MangaInfoPerson?,
  ));
}

/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaInfoPersonCopyWith<$Res> get staff {
  
  return $MangaInfoPersonCopyWith<$Res>(_self.staff, (value) {
    return _then(_self.copyWith(staff: value));
  });
}/// Create a copy of MangaInfoStaffItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaInfoPersonCopyWith<$Res>? get character {
    if (_self.character == null) {
    return null;
  }

  return $MangaInfoPersonCopyWith<$Res>(_self.character!, (value) {
    return _then(_self.copyWith(character: value));
  });
}
}


/// @nodoc
mixin _$MangaInfoPerson {

 String get imageUrl; String get title; String? get subtitle;
/// Create a copy of MangaInfoPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaInfoPersonCopyWith<MangaInfoPerson> get copyWith => _$MangaInfoPersonCopyWithImpl<MangaInfoPerson>(this as MangaInfoPerson, _$identity);

  /// Serializes this MangaInfoPerson to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MangaInfoPerson;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaInfoPerson&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MangaInfoPerson;
  return Object.hash(runtimeType,_this.imageUrl,_this.title,_this.subtitle);
}

@override
String toString() {
  final _this = this as MangaInfoPerson;
  return 'MangaInfoPerson(imageUrl: ${_this.imageUrl}, title: ${_this.title}, subtitle: ${_this.subtitle})';
}


}

/// @nodoc
abstract mixin class $MangaInfoPersonCopyWith<$Res>  {
  factory $MangaInfoPersonCopyWith(MangaInfoPerson value, $Res Function(MangaInfoPerson) _then) = _$MangaInfoPersonCopyWithImpl;
@useResult
$Res call({
 String imageUrl, String title, String? subtitle
});




}
/// @nodoc
class _$MangaInfoPersonCopyWithImpl<$Res>
    implements $MangaInfoPersonCopyWith<$Res> {
  _$MangaInfoPersonCopyWithImpl(this._self, this._then);

  final MangaInfoPerson _self;
  final $Res Function(MangaInfoPerson) _then;

/// Create a copy of MangaInfoPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,}) {
  return _then(MangaInfoPerson(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _MangaInfoPerson implements MangaInfoPerson {
  const _MangaInfoPerson({required this.imageUrl, required this.title, this.subtitle});
  factory _MangaInfoPerson.fromJson(Map<String, dynamic> json) => _$MangaInfoPersonFromJson(json);

@override final  String imageUrl;
@override final  String title;
@override final  String? subtitle;

/// Create a copy of MangaInfoPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaInfoPersonCopyWith<_MangaInfoPerson> get copyWith => __$MangaInfoPersonCopyWithImpl<_MangaInfoPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaInfoPersonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaInfoPerson&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageUrl,title,subtitle);
}

@override
String toString() {
    return 'MangaInfoPerson(imageUrl: $imageUrl, title: $title, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$MangaInfoPersonCopyWith<$Res> implements $MangaInfoPersonCopyWith<$Res> {
  factory _$MangaInfoPersonCopyWith(_MangaInfoPerson value, $Res Function(_MangaInfoPerson) _then) = __$MangaInfoPersonCopyWithImpl;
@override @useResult
$Res call({
 String imageUrl, String title, String? subtitle
});




}
/// @nodoc
class __$MangaInfoPersonCopyWithImpl<$Res>
    implements _$MangaInfoPersonCopyWith<$Res> {
  __$MangaInfoPersonCopyWithImpl(this._self, this._then);

  final _MangaInfoPerson _self;
  final $Res Function(_MangaInfoPerson) _then;

/// Create a copy of MangaInfoPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,}) {
  return _then(_MangaInfoPerson(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TagSection {

 String get id; String get title; List<Tag> get tags;
/// Create a copy of TagSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagSectionCopyWith<TagSection> get copyWith => _$TagSectionCopyWithImpl<TagSection>(this as TagSection, _$identity);

  /// Serializes this TagSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagSection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagSection;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as TagSection;
  return 'TagSection(id: ${_this.id}, title: ${_this.title}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $TagSectionCopyWith<$Res>  {
  factory $TagSectionCopyWith(TagSection value, $Res Function(TagSection) _then) = _$TagSectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<Tag> tags
});




}
/// @nodoc
class _$TagSectionCopyWithImpl<$Res>
    implements $TagSectionCopyWith<$Res> {
  _$TagSectionCopyWithImpl(this._self, this._then);

  final TagSection _self;
  final $Res Function(TagSection) _then;

/// Create a copy of TagSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? tags = null,}) {
  return _then(TagSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _TagSection implements TagSection {
  const _TagSection({required this.id, required this.title, required  List<Tag> tags}): _tags = tags;
  factory _TagSection.fromJson(Map<String, dynamic> json) => _$TagSectionFromJson(json);

@override final  String id;
@override final  String title;
 final  List<Tag> _tags;
@override List<Tag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of TagSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagSectionCopyWith<_TagSection> get copyWith => __$TagSectionCopyWithImpl<_TagSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'TagSection(id: $id, title: $title, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$TagSectionCopyWith<$Res> implements $TagSectionCopyWith<$Res> {
  factory _$TagSectionCopyWith(_TagSection value, $Res Function(_TagSection) _then) = __$TagSectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, List<Tag> tags
});




}
/// @nodoc
class __$TagSectionCopyWithImpl<$Res>
    implements _$TagSectionCopyWith<$Res> {
  __$TagSectionCopyWithImpl(this._self, this._then);

  final _TagSection _self;
  final $Res Function(_TagSection) _then;

/// Create a copy of TagSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? tags = null,}) {
  return _then(_TagSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>,
  ));
}


}


/// @nodoc
mixin _$Tag {

 String get id; String get title;
/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagCopyWith<Tag> get copyWith => _$TagCopyWithImpl<Tag>(this as Tag, _$identity);

  /// Serializes this Tag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Tag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tag&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Tag;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as Tag;
  return 'Tag(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $TagCopyWith<$Res>  {
  factory $TagCopyWith(Tag value, $Res Function(Tag) _then) = _$TagCopyWithImpl;
@useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class _$TagCopyWithImpl<$Res>
    implements $TagCopyWith<$Res> {
  _$TagCopyWithImpl(this._self, this._then);

  final Tag _self;
  final $Res Function(Tag) _then;

/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(Tag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Tag implements Tag {
  const _Tag({required this.id, required this.title});
  factory _Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);

@override final  String id;
@override final  String title;

/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagCopyWith<_Tag> get copyWith => __$TagCopyWithImpl<_Tag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tag&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'Tag(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$TagCopyWith<$Res> implements $TagCopyWith<$Res> {
  factory _$TagCopyWith(_Tag value, $Res Function(_Tag) _then) = __$TagCopyWithImpl;
@override @useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class __$TagCopyWithImpl<$Res>
    implements _$TagCopyWith<$Res> {
  __$TagCopyWithImpl(this._self, this._then);

  final _Tag _self;
  final $Res Function(_Tag) _then;

/// Create a copy of Tag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_Tag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Chapter {

 String get chapterId; SourceManga get sourceManga; String get langCode; num get chapNum; String? get title; String? get version; num? get volume; Map<String, String>? get additionalInfo;@NullableTimestampSerializer() DateTime? get publishDate;@NullableTimestampSerializer() DateTime? get creationDate; num? get sortingIndex;
/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterCopyWith<Chapter> get copyWith => _$ChapterCopyWithImpl<Chapter>(this as Chapter, _$identity);

  /// Serializes this Chapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Chapter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Chapter&&(identical(other.chapterId, _this.chapterId) || other.chapterId == _this.chapterId)&&(identical(other.sourceManga, _this.sourceManga) || other.sourceManga == _this.sourceManga)&&(identical(other.langCode, _this.langCode) || other.langCode == _this.langCode)&&(identical(other.chapNum, _this.chapNum) || other.chapNum == _this.chapNum)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.volume, _this.volume) || other.volume == _this.volume)&&const DeepCollectionEquality().equals(other.additionalInfo, _this.additionalInfo)&&(identical(other.publishDate, _this.publishDate) || other.publishDate == _this.publishDate)&&(identical(other.creationDate, _this.creationDate) || other.creationDate == _this.creationDate)&&(identical(other.sortingIndex, _this.sortingIndex) || other.sortingIndex == _this.sortingIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Chapter;
  return Object.hash(runtimeType,_this.chapterId,_this.sourceManga,_this.langCode,_this.chapNum,_this.title,_this.version,_this.volume,const DeepCollectionEquality().hash(_this.additionalInfo),_this.publishDate,_this.creationDate,_this.sortingIndex);
}

@override
String toString() {
  final _this = this as Chapter;
  return 'Chapter(chapterId: ${_this.chapterId}, sourceManga: ${_this.sourceManga}, langCode: ${_this.langCode}, chapNum: ${_this.chapNum}, title: ${_this.title}, version: ${_this.version}, volume: ${_this.volume}, additionalInfo: ${_this.additionalInfo}, publishDate: ${_this.publishDate}, creationDate: ${_this.creationDate}, sortingIndex: ${_this.sortingIndex})';
}


}

/// @nodoc
abstract mixin class $ChapterCopyWith<$Res>  {
  factory $ChapterCopyWith(Chapter value, $Res Function(Chapter) _then) = _$ChapterCopyWithImpl;
@useResult
$Res call({
 String chapterId, SourceManga sourceManga, String langCode, num chapNum, String? title, String? version, num? volume, Map<String, String>? additionalInfo,@NullableTimestampSerializer() DateTime? publishDate,@NullableTimestampSerializer() DateTime? creationDate, num? sortingIndex
});


$SourceMangaCopyWith<$Res> get sourceManga;

}
/// @nodoc
class _$ChapterCopyWithImpl<$Res>
    implements $ChapterCopyWith<$Res> {
  _$ChapterCopyWithImpl(this._self, this._then);

  final Chapter _self;
  final $Res Function(Chapter) _then;

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapterId = null,Object? sourceManga = null,Object? langCode = null,Object? chapNum = null,Object? title = freezed,Object? version = freezed,Object? volume = freezed,Object? additionalInfo = freezed,Object? publishDate = freezed,Object? creationDate = freezed,Object? sortingIndex = freezed,}) {
  return _then(Chapter(
chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,langCode: null == langCode ? _self.langCode : langCode // ignore: cast_nullable_to_non_nullable
as String,chapNum: null == chapNum ? _self.chapNum : chapNum // ignore: cast_nullable_to_non_nullable
as num,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,volume: freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as num?,additionalInfo: freezed == additionalInfo ? _self.additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,publishDate: freezed == publishDate ? _self.publishDate : publishDate // ignore: cast_nullable_to_non_nullable
as DateTime?,creationDate: freezed == creationDate ? _self.creationDate : creationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,sortingIndex: freezed == sortingIndex ? _self.sortingIndex : sortingIndex // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}
/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _Chapter implements Chapter {
  const _Chapter({required this.chapterId, required this.sourceManga, required this.langCode, required this.chapNum, this.title, this.version, this.volume,  Map<String, String>? additionalInfo, @NullableTimestampSerializer() this.publishDate, @NullableTimestampSerializer() this.creationDate, this.sortingIndex}): _additionalInfo = additionalInfo;
  factory _Chapter.fromJson(Map<String, dynamic> json) => _$ChapterFromJson(json);

@override final  String chapterId;
@override final  SourceManga sourceManga;
@override final  String langCode;
@override final  num chapNum;
@override final  String? title;
@override final  String? version;
@override final  num? volume;
 final  Map<String, String>? _additionalInfo;
@override Map<String, String>? get additionalInfo {
  final value = _additionalInfo;
  if (value == null) return null;
  if (_additionalInfo is EqualUnmodifiableMapView) return _additionalInfo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@NullableTimestampSerializer() final  DateTime? publishDate;
@override@NullableTimestampSerializer() final  DateTime? creationDate;
@override final  num? sortingIndex;

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChapterCopyWith<_Chapter> get copyWith => __$ChapterCopyWithImpl<_Chapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChapterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Chapter&&(identical(other.chapterId, chapterId) || other.chapterId == chapterId)&&(identical(other.sourceManga, sourceManga) || other.sourceManga == sourceManga)&&(identical(other.langCode, langCode) || other.langCode == langCode)&&(identical(other.chapNum, chapNum) || other.chapNum == chapNum)&&(identical(other.title, title) || other.title == title)&&(identical(other.version, version) || other.version == version)&&(identical(other.volume, volume) || other.volume == volume)&&const DeepCollectionEquality().equals(other.additionalInfo, _additionalInfo)&&(identical(other.publishDate, publishDate) || other.publishDate == publishDate)&&(identical(other.creationDate, creationDate) || other.creationDate == creationDate)&&(identical(other.sortingIndex, sortingIndex) || other.sortingIndex == sortingIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapterId,sourceManga,langCode,chapNum,title,version,volume,const DeepCollectionEquality().hash(_additionalInfo),publishDate,creationDate,sortingIndex);
}

@override
String toString() {
    return 'Chapter(chapterId: $chapterId, sourceManga: $sourceManga, langCode: $langCode, chapNum: $chapNum, title: $title, version: $version, volume: $volume, additionalInfo: $additionalInfo, publishDate: $publishDate, creationDate: $creationDate, sortingIndex: $sortingIndex)';
}


}

/// @nodoc
abstract mixin class _$ChapterCopyWith<$Res> implements $ChapterCopyWith<$Res> {
  factory _$ChapterCopyWith(_Chapter value, $Res Function(_Chapter) _then) = __$ChapterCopyWithImpl;
@override @useResult
$Res call({
 String chapterId, SourceManga sourceManga, String langCode, num chapNum, String? title, String? version, num? volume, Map<String, String>? additionalInfo,@NullableTimestampSerializer() DateTime? publishDate,@NullableTimestampSerializer() DateTime? creationDate, num? sortingIndex
});


@override $SourceMangaCopyWith<$Res> get sourceManga;

}
/// @nodoc
class __$ChapterCopyWithImpl<$Res>
    implements _$ChapterCopyWith<$Res> {
  __$ChapterCopyWithImpl(this._self, this._then);

  final _Chapter _self;
  final $Res Function(_Chapter) _then;

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapterId = null,Object? sourceManga = null,Object? langCode = null,Object? chapNum = null,Object? title = freezed,Object? version = freezed,Object? volume = freezed,Object? additionalInfo = freezed,Object? publishDate = freezed,Object? creationDate = freezed,Object? sortingIndex = freezed,}) {
  return _then(_Chapter(
chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,langCode: null == langCode ? _self.langCode : langCode // ignore: cast_nullable_to_non_nullable
as String,chapNum: null == chapNum ? _self.chapNum : chapNum // ignore: cast_nullable_to_non_nullable
as num,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,volume: freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as num?,additionalInfo: freezed == additionalInfo ? _self._additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,publishDate: freezed == publishDate ? _self.publishDate : publishDate // ignore: cast_nullable_to_non_nullable
as DateTime?,creationDate: freezed == creationDate ? _self.creationDate : creationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,sortingIndex: freezed == sortingIndex ? _self.sortingIndex : sortingIndex // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

/// Create a copy of Chapter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}
}


/// @nodoc
mixin _$MangaProgress {

 SourceManga get sourceManga; Chapter get lastReadChapter;@NullableTimestampSerializer() DateTime? get lastReadTime; num? get userRating;
/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaProgressCopyWith<MangaProgress> get copyWith => _$MangaProgressCopyWithImpl<MangaProgress>(this as MangaProgress, _$identity);

  /// Serializes this MangaProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MangaProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaProgress&&(identical(other.sourceManga, _this.sourceManga) || other.sourceManga == _this.sourceManga)&&(identical(other.lastReadChapter, _this.lastReadChapter) || other.lastReadChapter == _this.lastReadChapter)&&(identical(other.lastReadTime, _this.lastReadTime) || other.lastReadTime == _this.lastReadTime)&&(identical(other.userRating, _this.userRating) || other.userRating == _this.userRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MangaProgress;
  return Object.hash(runtimeType,_this.sourceManga,_this.lastReadChapter,_this.lastReadTime,_this.userRating);
}

@override
String toString() {
  final _this = this as MangaProgress;
  return 'MangaProgress(sourceManga: ${_this.sourceManga}, lastReadChapter: ${_this.lastReadChapter}, lastReadTime: ${_this.lastReadTime}, userRating: ${_this.userRating})';
}


}

/// @nodoc
abstract mixin class $MangaProgressCopyWith<$Res>  {
  factory $MangaProgressCopyWith(MangaProgress value, $Res Function(MangaProgress) _then) = _$MangaProgressCopyWithImpl;
@useResult
$Res call({
 SourceManga sourceManga, Chapter lastReadChapter,@NullableTimestampSerializer() DateTime? lastReadTime, num? userRating
});


$SourceMangaCopyWith<$Res> get sourceManga;$ChapterCopyWith<$Res> get lastReadChapter;

}
/// @nodoc
class _$MangaProgressCopyWithImpl<$Res>
    implements $MangaProgressCopyWith<$Res> {
  _$MangaProgressCopyWithImpl(this._self, this._then);

  final MangaProgress _self;
  final $Res Function(MangaProgress) _then;

/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceManga = null,Object? lastReadChapter = null,Object? lastReadTime = freezed,Object? userRating = freezed,}) {
  return _then(MangaProgress(
sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,lastReadChapter: null == lastReadChapter ? _self.lastReadChapter : lastReadChapter // ignore: cast_nullable_to_non_nullable
as Chapter,lastReadTime: freezed == lastReadTime ? _self.lastReadTime : lastReadTime // ignore: cast_nullable_to_non_nullable
as DateTime?,userRating: freezed == userRating ? _self.userRating : userRating // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}
/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterCopyWith<$Res> get lastReadChapter {
  
  return $ChapterCopyWith<$Res>(_self.lastReadChapter, (value) {
    return _then(_self.copyWith(lastReadChapter: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _MangaProgress implements MangaProgress {
  const _MangaProgress({required this.sourceManga, required this.lastReadChapter, @NullableTimestampSerializer() this.lastReadTime, this.userRating});
  factory _MangaProgress.fromJson(Map<String, dynamic> json) => _$MangaProgressFromJson(json);

@override final  SourceManga sourceManga;
@override final  Chapter lastReadChapter;
@override@NullableTimestampSerializer() final  DateTime? lastReadTime;
@override final  num? userRating;

/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaProgressCopyWith<_MangaProgress> get copyWith => __$MangaProgressCopyWithImpl<_MangaProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaProgress&&(identical(other.sourceManga, sourceManga) || other.sourceManga == sourceManga)&&(identical(other.lastReadChapter, lastReadChapter) || other.lastReadChapter == lastReadChapter)&&(identical(other.lastReadTime, lastReadTime) || other.lastReadTime == lastReadTime)&&(identical(other.userRating, userRating) || other.userRating == userRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceManga,lastReadChapter,lastReadTime,userRating);
}

@override
String toString() {
    return 'MangaProgress(sourceManga: $sourceManga, lastReadChapter: $lastReadChapter, lastReadTime: $lastReadTime, userRating: $userRating)';
}


}

/// @nodoc
abstract mixin class _$MangaProgressCopyWith<$Res> implements $MangaProgressCopyWith<$Res> {
  factory _$MangaProgressCopyWith(_MangaProgress value, $Res Function(_MangaProgress) _then) = __$MangaProgressCopyWithImpl;
@override @useResult
$Res call({
 SourceManga sourceManga, Chapter lastReadChapter,@NullableTimestampSerializer() DateTime? lastReadTime, num? userRating
});


@override $SourceMangaCopyWith<$Res> get sourceManga;@override $ChapterCopyWith<$Res> get lastReadChapter;

}
/// @nodoc
class __$MangaProgressCopyWithImpl<$Res>
    implements _$MangaProgressCopyWith<$Res> {
  __$MangaProgressCopyWithImpl(this._self, this._then);

  final _MangaProgress _self;
  final $Res Function(_MangaProgress) _then;

/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceManga = null,Object? lastReadChapter = null,Object? lastReadTime = freezed,Object? userRating = freezed,}) {
  return _then(_MangaProgress(
sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,lastReadChapter: null == lastReadChapter ? _self.lastReadChapter : lastReadChapter // ignore: cast_nullable_to_non_nullable
as Chapter,lastReadTime: freezed == lastReadTime ? _self.lastReadTime : lastReadTime // ignore: cast_nullable_to_non_nullable
as DateTime?,userRating: freezed == userRating ? _self.userRating : userRating // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}/// Create a copy of MangaProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterCopyWith<$Res> get lastReadChapter {
  
  return $ChapterCopyWith<$Res>(_self.lastReadChapter, (value) {
    return _then(_self.copyWith(lastReadChapter: value));
  });
}
}


/// @nodoc
mixin _$TrackedMangaChapterReadAction {

 String get id; SourceManga get sourceManga; Chapter? get readChapter; String get chapterId; String get chapterSourceId; String get chapterMangaId; num get chapterNum; num? get chapterVolume;@TimestampSerializer() DateTime get creationDate; int get errorCount;@NullableTimestampSerializer() DateTime? get lastErrorDate;
/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackedMangaChapterReadActionCopyWith<TrackedMangaChapterReadAction> get copyWith => _$TrackedMangaChapterReadActionCopyWithImpl<TrackedMangaChapterReadAction>(this as TrackedMangaChapterReadAction, _$identity);

  /// Serializes this TrackedMangaChapterReadAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackedMangaChapterReadAction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackedMangaChapterReadAction&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sourceManga, _this.sourceManga) || other.sourceManga == _this.sourceManga)&&(identical(other.readChapter, _this.readChapter) || other.readChapter == _this.readChapter)&&(identical(other.chapterId, _this.chapterId) || other.chapterId == _this.chapterId)&&(identical(other.chapterSourceId, _this.chapterSourceId) || other.chapterSourceId == _this.chapterSourceId)&&(identical(other.chapterMangaId, _this.chapterMangaId) || other.chapterMangaId == _this.chapterMangaId)&&(identical(other.chapterNum, _this.chapterNum) || other.chapterNum == _this.chapterNum)&&(identical(other.chapterVolume, _this.chapterVolume) || other.chapterVolume == _this.chapterVolume)&&(identical(other.creationDate, _this.creationDate) || other.creationDate == _this.creationDate)&&(identical(other.errorCount, _this.errorCount) || other.errorCount == _this.errorCount)&&(identical(other.lastErrorDate, _this.lastErrorDate) || other.lastErrorDate == _this.lastErrorDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackedMangaChapterReadAction;
  return Object.hash(runtimeType,_this.id,_this.sourceManga,_this.readChapter,_this.chapterId,_this.chapterSourceId,_this.chapterMangaId,_this.chapterNum,_this.chapterVolume,_this.creationDate,_this.errorCount,_this.lastErrorDate);
}

@override
String toString() {
  final _this = this as TrackedMangaChapterReadAction;
  return 'TrackedMangaChapterReadAction(id: ${_this.id}, sourceManga: ${_this.sourceManga}, readChapter: ${_this.readChapter}, chapterId: ${_this.chapterId}, chapterSourceId: ${_this.chapterSourceId}, chapterMangaId: ${_this.chapterMangaId}, chapterNum: ${_this.chapterNum}, chapterVolume: ${_this.chapterVolume}, creationDate: ${_this.creationDate}, errorCount: ${_this.errorCount}, lastErrorDate: ${_this.lastErrorDate})';
}


}

/// @nodoc
abstract mixin class $TrackedMangaChapterReadActionCopyWith<$Res>  {
  factory $TrackedMangaChapterReadActionCopyWith(TrackedMangaChapterReadAction value, $Res Function(TrackedMangaChapterReadAction) _then) = _$TrackedMangaChapterReadActionCopyWithImpl;
@useResult
$Res call({
 String id, SourceManga sourceManga, Chapter? readChapter, String chapterId, String chapterSourceId, String chapterMangaId, num chapterNum, num? chapterVolume,@TimestampSerializer() DateTime creationDate, int errorCount,@NullableTimestampSerializer() DateTime? lastErrorDate
});


$SourceMangaCopyWith<$Res> get sourceManga;$ChapterCopyWith<$Res>? get readChapter;

}
/// @nodoc
class _$TrackedMangaChapterReadActionCopyWithImpl<$Res>
    implements $TrackedMangaChapterReadActionCopyWith<$Res> {
  _$TrackedMangaChapterReadActionCopyWithImpl(this._self, this._then);

  final TrackedMangaChapterReadAction _self;
  final $Res Function(TrackedMangaChapterReadAction) _then;

/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sourceManga = null,Object? readChapter = freezed,Object? chapterId = null,Object? chapterSourceId = null,Object? chapterMangaId = null,Object? chapterNum = null,Object? chapterVolume = freezed,Object? creationDate = null,Object? errorCount = null,Object? lastErrorDate = freezed,}) {
  return _then(TrackedMangaChapterReadAction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,readChapter: freezed == readChapter ? _self.readChapter : readChapter // ignore: cast_nullable_to_non_nullable
as Chapter?,chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,chapterSourceId: null == chapterSourceId ? _self.chapterSourceId : chapterSourceId // ignore: cast_nullable_to_non_nullable
as String,chapterMangaId: null == chapterMangaId ? _self.chapterMangaId : chapterMangaId // ignore: cast_nullable_to_non_nullable
as String,chapterNum: null == chapterNum ? _self.chapterNum : chapterNum // ignore: cast_nullable_to_non_nullable
as num,chapterVolume: freezed == chapterVolume ? _self.chapterVolume : chapterVolume // ignore: cast_nullable_to_non_nullable
as num?,creationDate: null == creationDate ? _self.creationDate : creationDate // ignore: cast_nullable_to_non_nullable
as DateTime,errorCount: null == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as int,lastErrorDate: freezed == lastErrorDate ? _self.lastErrorDate : lastErrorDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterCopyWith<$Res>? get readChapter {
    if (_self.readChapter == null) {
    return null;
  }

  return $ChapterCopyWith<$Res>(_self.readChapter!, (value) {
    return _then(_self.copyWith(readChapter: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _TrackedMangaChapterReadAction implements TrackedMangaChapterReadAction {
  const _TrackedMangaChapterReadAction({required this.id, required this.sourceManga, this.readChapter, required this.chapterId, required this.chapterSourceId, required this.chapterMangaId, required this.chapterNum, this.chapterVolume, @TimestampSerializer() required this.creationDate, required this.errorCount, @NullableTimestampSerializer() this.lastErrorDate});
  factory _TrackedMangaChapterReadAction.fromJson(Map<String, dynamic> json) => _$TrackedMangaChapterReadActionFromJson(json);

@override final  String id;
@override final  SourceManga sourceManga;
@override final  Chapter? readChapter;
@override final  String chapterId;
@override final  String chapterSourceId;
@override final  String chapterMangaId;
@override final  num chapterNum;
@override final  num? chapterVolume;
@override@TimestampSerializer() final  DateTime creationDate;
@override final  int errorCount;
@override@NullableTimestampSerializer() final  DateTime? lastErrorDate;

/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackedMangaChapterReadActionCopyWith<_TrackedMangaChapterReadAction> get copyWith => __$TrackedMangaChapterReadActionCopyWithImpl<_TrackedMangaChapterReadAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackedMangaChapterReadActionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackedMangaChapterReadAction&&(identical(other.id, id) || other.id == id)&&(identical(other.sourceManga, sourceManga) || other.sourceManga == sourceManga)&&(identical(other.readChapter, readChapter) || other.readChapter == readChapter)&&(identical(other.chapterId, chapterId) || other.chapterId == chapterId)&&(identical(other.chapterSourceId, chapterSourceId) || other.chapterSourceId == chapterSourceId)&&(identical(other.chapterMangaId, chapterMangaId) || other.chapterMangaId == chapterMangaId)&&(identical(other.chapterNum, chapterNum) || other.chapterNum == chapterNum)&&(identical(other.chapterVolume, chapterVolume) || other.chapterVolume == chapterVolume)&&(identical(other.creationDate, creationDate) || other.creationDate == creationDate)&&(identical(other.errorCount, errorCount) || other.errorCount == errorCount)&&(identical(other.lastErrorDate, lastErrorDate) || other.lastErrorDate == lastErrorDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,sourceManga,readChapter,chapterId,chapterSourceId,chapterMangaId,chapterNum,chapterVolume,creationDate,errorCount,lastErrorDate);
}

@override
String toString() {
    return 'TrackedMangaChapterReadAction(id: $id, sourceManga: $sourceManga, readChapter: $readChapter, chapterId: $chapterId, chapterSourceId: $chapterSourceId, chapterMangaId: $chapterMangaId, chapterNum: $chapterNum, chapterVolume: $chapterVolume, creationDate: $creationDate, errorCount: $errorCount, lastErrorDate: $lastErrorDate)';
}


}

/// @nodoc
abstract mixin class _$TrackedMangaChapterReadActionCopyWith<$Res> implements $TrackedMangaChapterReadActionCopyWith<$Res> {
  factory _$TrackedMangaChapterReadActionCopyWith(_TrackedMangaChapterReadAction value, $Res Function(_TrackedMangaChapterReadAction) _then) = __$TrackedMangaChapterReadActionCopyWithImpl;
@override @useResult
$Res call({
 String id, SourceManga sourceManga, Chapter? readChapter, String chapterId, String chapterSourceId, String chapterMangaId, num chapterNum, num? chapterVolume,@TimestampSerializer() DateTime creationDate, int errorCount,@NullableTimestampSerializer() DateTime? lastErrorDate
});


@override $SourceMangaCopyWith<$Res> get sourceManga;@override $ChapterCopyWith<$Res>? get readChapter;

}
/// @nodoc
class __$TrackedMangaChapterReadActionCopyWithImpl<$Res>
    implements _$TrackedMangaChapterReadActionCopyWith<$Res> {
  __$TrackedMangaChapterReadActionCopyWithImpl(this._self, this._then);

  final _TrackedMangaChapterReadAction _self;
  final $Res Function(_TrackedMangaChapterReadAction) _then;

/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sourceManga = null,Object? readChapter = freezed,Object? chapterId = null,Object? chapterSourceId = null,Object? chapterMangaId = null,Object? chapterNum = null,Object? chapterVolume = freezed,Object? creationDate = null,Object? errorCount = null,Object? lastErrorDate = freezed,}) {
  return _then(_TrackedMangaChapterReadAction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,readChapter: freezed == readChapter ? _self.readChapter : readChapter // ignore: cast_nullable_to_non_nullable
as Chapter?,chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,chapterSourceId: null == chapterSourceId ? _self.chapterSourceId : chapterSourceId // ignore: cast_nullable_to_non_nullable
as String,chapterMangaId: null == chapterMangaId ? _self.chapterMangaId : chapterMangaId // ignore: cast_nullable_to_non_nullable
as String,chapterNum: null == chapterNum ? _self.chapterNum : chapterNum // ignore: cast_nullable_to_non_nullable
as num,chapterVolume: freezed == chapterVolume ? _self.chapterVolume : chapterVolume // ignore: cast_nullable_to_non_nullable
as num?,creationDate: null == creationDate ? _self.creationDate : creationDate // ignore: cast_nullable_to_non_nullable
as DateTime,errorCount: null == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as int,lastErrorDate: freezed == lastErrorDate ? _self.lastErrorDate : lastErrorDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}/// Create a copy of TrackedMangaChapterReadAction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterCopyWith<$Res>? get readChapter {
    if (_self.readChapter == null) {
    return null;
  }

  return $ChapterCopyWith<$Res>(_self.readChapter!, (value) {
    return _then(_self.copyWith(readChapter: value));
  });
}
}


/// @nodoc
mixin _$ChapterReadActionQueueProcessingResult {

 List<String> get successfulItems; List<String> get failedItems;
/// Create a copy of ChapterReadActionQueueProcessingResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterReadActionQueueProcessingResultCopyWith<ChapterReadActionQueueProcessingResult> get copyWith => _$ChapterReadActionQueueProcessingResultCopyWithImpl<ChapterReadActionQueueProcessingResult>(this as ChapterReadActionQueueProcessingResult, _$identity);

  /// Serializes this ChapterReadActionQueueProcessingResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChapterReadActionQueueProcessingResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChapterReadActionQueueProcessingResult&&const DeepCollectionEquality().equals(other.successfulItems, _this.successfulItems)&&const DeepCollectionEquality().equals(other.failedItems, _this.failedItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChapterReadActionQueueProcessingResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.successfulItems),const DeepCollectionEquality().hash(_this.failedItems));
}

@override
String toString() {
  final _this = this as ChapterReadActionQueueProcessingResult;
  return 'ChapterReadActionQueueProcessingResult(successfulItems: ${_this.successfulItems}, failedItems: ${_this.failedItems})';
}


}

/// @nodoc
abstract mixin class $ChapterReadActionQueueProcessingResultCopyWith<$Res>  {
  factory $ChapterReadActionQueueProcessingResultCopyWith(ChapterReadActionQueueProcessingResult value, $Res Function(ChapterReadActionQueueProcessingResult) _then) = _$ChapterReadActionQueueProcessingResultCopyWithImpl;
@useResult
$Res call({
 List<String> successfulItems, List<String> failedItems
});




}
/// @nodoc
class _$ChapterReadActionQueueProcessingResultCopyWithImpl<$Res>
    implements $ChapterReadActionQueueProcessingResultCopyWith<$Res> {
  _$ChapterReadActionQueueProcessingResultCopyWithImpl(this._self, this._then);

  final ChapterReadActionQueueProcessingResult _self;
  final $Res Function(ChapterReadActionQueueProcessingResult) _then;

/// Create a copy of ChapterReadActionQueueProcessingResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? successfulItems = null,Object? failedItems = null,}) {
  return _then(ChapterReadActionQueueProcessingResult(
successfulItems: null == successfulItems ? _self.successfulItems : successfulItems // ignore: cast_nullable_to_non_nullable
as List<String>,failedItems: null == failedItems ? _self.failedItems : failedItems // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ChapterReadActionQueueProcessingResult implements ChapterReadActionQueueProcessingResult {
  const _ChapterReadActionQueueProcessingResult({ List<String> successfulItems = const [],  List<String> failedItems = const []}): _successfulItems = successfulItems,_failedItems = failedItems;
  factory _ChapterReadActionQueueProcessingResult.fromJson(Map<String, dynamic> json) => _$ChapterReadActionQueueProcessingResultFromJson(json);

 final  List<String> _successfulItems;
@override@JsonKey() List<String> get successfulItems {
  if (_successfulItems is EqualUnmodifiableListView) return _successfulItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_successfulItems);
}

 final  List<String> _failedItems;
@override@JsonKey() List<String> get failedItems {
  if (_failedItems is EqualUnmodifiableListView) return _failedItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failedItems);
}


/// Create a copy of ChapterReadActionQueueProcessingResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChapterReadActionQueueProcessingResultCopyWith<_ChapterReadActionQueueProcessingResult> get copyWith => __$ChapterReadActionQueueProcessingResultCopyWithImpl<_ChapterReadActionQueueProcessingResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChapterReadActionQueueProcessingResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChapterReadActionQueueProcessingResult&&const DeepCollectionEquality().equals(other.successfulItems, _successfulItems)&&const DeepCollectionEquality().equals(other.failedItems, _failedItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_successfulItems),const DeepCollectionEquality().hash(_failedItems));
}

@override
String toString() {
    return 'ChapterReadActionQueueProcessingResult(successfulItems: $successfulItems, failedItems: $failedItems)';
}


}

/// @nodoc
abstract mixin class _$ChapterReadActionQueueProcessingResultCopyWith<$Res> implements $ChapterReadActionQueueProcessingResultCopyWith<$Res> {
  factory _$ChapterReadActionQueueProcessingResultCopyWith(_ChapterReadActionQueueProcessingResult value, $Res Function(_ChapterReadActionQueueProcessingResult) _then) = __$ChapterReadActionQueueProcessingResultCopyWithImpl;
@override @useResult
$Res call({
 List<String> successfulItems, List<String> failedItems
});




}
/// @nodoc
class __$ChapterReadActionQueueProcessingResultCopyWithImpl<$Res>
    implements _$ChapterReadActionQueueProcessingResultCopyWith<$Res> {
  __$ChapterReadActionQueueProcessingResultCopyWithImpl(this._self, this._then);

  final _ChapterReadActionQueueProcessingResult _self;
  final $Res Function(_ChapterReadActionQueueProcessingResult) _then;

/// Create a copy of ChapterReadActionQueueProcessingResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? successfulItems = null,Object? failedItems = null,}) {
  return _then(_ChapterReadActionQueueProcessingResult(
successfulItems: null == successfulItems ? _self._successfulItems : successfulItems // ignore: cast_nullable_to_non_nullable
as List<String>,failedItems: null == failedItems ? _self._failedItems : failedItems // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ManagedCollection {

 String get id; String get title;/// Collections sharing a group are mutually exclusive: a title is in at
/// most one of them, and an add/move into one removes it from the others.
 String? get exclusiveGroup;
/// Create a copy of ManagedCollection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionCopyWith<ManagedCollection> get copyWith => _$ManagedCollectionCopyWithImpl<ManagedCollection>(this as ManagedCollection, _$identity);

  /// Serializes this ManagedCollection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagedCollection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.exclusiveGroup, _this.exclusiveGroup) || other.exclusiveGroup == _this.exclusiveGroup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagedCollection;
  return Object.hash(runtimeType,_this.id,_this.title,_this.exclusiveGroup);
}

@override
String toString() {
  final _this = this as ManagedCollection;
  return 'ManagedCollection(id: ${_this.id}, title: ${_this.title}, exclusiveGroup: ${_this.exclusiveGroup})';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionCopyWith<$Res>  {
  factory $ManagedCollectionCopyWith(ManagedCollection value, $Res Function(ManagedCollection) _then) = _$ManagedCollectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? exclusiveGroup
});




}
/// @nodoc
class _$ManagedCollectionCopyWithImpl<$Res>
    implements $ManagedCollectionCopyWith<$Res> {
  _$ManagedCollectionCopyWithImpl(this._self, this._then);

  final ManagedCollection _self;
  final $Res Function(ManagedCollection) _then;

/// Create a copy of ManagedCollection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? exclusiveGroup = freezed,}) {
  return _then(ManagedCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,exclusiveGroup: freezed == exclusiveGroup ? _self.exclusiveGroup : exclusiveGroup // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ManagedCollection implements ManagedCollection {
  const _ManagedCollection({required this.id, required this.title, this.exclusiveGroup});
  factory _ManagedCollection.fromJson(Map<String, dynamic> json) => _$ManagedCollectionFromJson(json);

@override final  String id;
@override final  String title;
/// Collections sharing a group are mutually exclusive: a title is in at
/// most one of them, and an add/move into one removes it from the others.
@override final  String? exclusiveGroup;

/// Create a copy of ManagedCollection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedCollectionCopyWith<_ManagedCollection> get copyWith => __$ManagedCollectionCopyWithImpl<_ManagedCollection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCollectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedCollection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.exclusiveGroup, exclusiveGroup) || other.exclusiveGroup == exclusiveGroup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,exclusiveGroup);
}

@override
String toString() {
    return 'ManagedCollection(id: $id, title: $title, exclusiveGroup: $exclusiveGroup)';
}


}

/// @nodoc
abstract mixin class _$ManagedCollectionCopyWith<$Res> implements $ManagedCollectionCopyWith<$Res> {
  factory _$ManagedCollectionCopyWith(_ManagedCollection value, $Res Function(_ManagedCollection) _then) = __$ManagedCollectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? exclusiveGroup
});




}
/// @nodoc
class __$ManagedCollectionCopyWithImpl<$Res>
    implements _$ManagedCollectionCopyWith<$Res> {
  __$ManagedCollectionCopyWithImpl(this._self, this._then);

  final _ManagedCollection _self;
  final $Res Function(_ManagedCollection) _then;

/// Create a copy of ManagedCollection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? exclusiveGroup = freezed,}) {
  return _then(_ManagedCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,exclusiveGroup: freezed == exclusiveGroup ? _self.exclusiveGroup : exclusiveGroup // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ManagedCollectionItems {

 String get collectionId; List<SourceManga> get items;
/// Create a copy of ManagedCollectionItems
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionItemsCopyWith<ManagedCollectionItems> get copyWith => _$ManagedCollectionItemsCopyWithImpl<ManagedCollectionItems>(this as ManagedCollectionItems, _$identity);

  /// Serializes this ManagedCollectionItems to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagedCollectionItems;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollectionItems&&(identical(other.collectionId, _this.collectionId) || other.collectionId == _this.collectionId)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagedCollectionItems;
  return Object.hash(runtimeType,_this.collectionId,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ManagedCollectionItems;
  return 'ManagedCollectionItems(collectionId: ${_this.collectionId}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionItemsCopyWith<$Res>  {
  factory $ManagedCollectionItemsCopyWith(ManagedCollectionItems value, $Res Function(ManagedCollectionItems) _then) = _$ManagedCollectionItemsCopyWithImpl;
@useResult
$Res call({
 String collectionId, List<SourceManga> items
});




}
/// @nodoc
class _$ManagedCollectionItemsCopyWithImpl<$Res>
    implements $ManagedCollectionItemsCopyWith<$Res> {
  _$ManagedCollectionItemsCopyWithImpl(this._self, this._then);

  final ManagedCollectionItems _self;
  final $Res Function(ManagedCollectionItems) _then;

/// Create a copy of ManagedCollectionItems
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? collectionId = null,Object? items = null,}) {
  return _then(ManagedCollectionItems(
collectionId: null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SourceManga>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ManagedCollectionItems implements ManagedCollectionItems {
  const _ManagedCollectionItems({required this.collectionId,  List<SourceManga> items = const []}): _items = items;
  factory _ManagedCollectionItems.fromJson(Map<String, dynamic> json) => _$ManagedCollectionItemsFromJson(json);

@override final  String collectionId;
 final  List<SourceManga> _items;
@override@JsonKey() List<SourceManga> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ManagedCollectionItems
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedCollectionItemsCopyWith<_ManagedCollectionItems> get copyWith => __$ManagedCollectionItemsCopyWithImpl<_ManagedCollectionItems>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCollectionItemsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedCollectionItems&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,collectionId,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ManagedCollectionItems(collectionId: $collectionId, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ManagedCollectionItemsCopyWith<$Res> implements $ManagedCollectionItemsCopyWith<$Res> {
  factory _$ManagedCollectionItemsCopyWith(_ManagedCollectionItems value, $Res Function(_ManagedCollectionItems) _then) = __$ManagedCollectionItemsCopyWithImpl;
@override @useResult
$Res call({
 String collectionId, List<SourceManga> items
});




}
/// @nodoc
class __$ManagedCollectionItemsCopyWithImpl<$Res>
    implements _$ManagedCollectionItemsCopyWith<$Res> {
  __$ManagedCollectionItemsCopyWithImpl(this._self, this._then);

  final _ManagedCollectionItems _self;
  final $Res Function(_ManagedCollectionItems) _then;

/// Create a copy of ManagedCollectionItems
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? collectionId = null,Object? items = null,}) {
  return _then(_ManagedCollectionItems(
collectionId: null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SourceManga>,
  ));
}


}

ManagedCollectionChange _$ManagedCollectionChangeFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'add':
          return ManagedCollectionAdd.fromJson(
            json
          );
                case 'remove':
          return ManagedCollectionRemove.fromJson(
            json
          );
                case 'move':
          return ManagedCollectionMove.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'ManagedCollectionChange',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$ManagedCollectionChange {

 String get id; SourceManga get sourceManga;
/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionChangeCopyWith<ManagedCollectionChange> get copyWith => _$ManagedCollectionChangeCopyWithImpl<ManagedCollectionChange>(this as ManagedCollectionChange, _$identity);

  /// Serializes this ManagedCollectionChange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagedCollectionChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollectionChange&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sourceManga, _this.sourceManga) || other.sourceManga == _this.sourceManga));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagedCollectionChange;
  return Object.hash(runtimeType,_this.id,_this.sourceManga);
}

@override
String toString() {
  final _this = this as ManagedCollectionChange;
  return 'ManagedCollectionChange(id: ${_this.id}, sourceManga: ${_this.sourceManga})';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionChangeCopyWith<$Res>  {
  factory $ManagedCollectionChangeCopyWith(ManagedCollectionChange value, $Res Function(ManagedCollectionChange) _then) = _$ManagedCollectionChangeCopyWithImpl;
@useResult
$Res call({
 String id, SourceManga sourceManga
});


$SourceMangaCopyWith<$Res> get sourceManga;

}
/// @nodoc
class _$ManagedCollectionChangeCopyWithImpl<$Res>
    implements $ManagedCollectionChangeCopyWith<$Res> {
  _$ManagedCollectionChangeCopyWithImpl(this._self, this._then);

  final ManagedCollectionChange _self;
  final $Res Function(ManagedCollectionChange) _then;

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sourceManga = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,
  ));
}
/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class ManagedCollectionAdd implements ManagedCollectionChange {
  const ManagedCollectionAdd({required this.id, required this.to, required this.sourceManga,  String? $type}): $type = $type ?? 'add';
  factory ManagedCollectionAdd.fromJson(Map<String, dynamic> json) => _$ManagedCollectionAddFromJson(json);

@override final  String id;
 final  ManagedCollection to;
@override final  SourceManga sourceManga;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionAddCopyWith<ManagedCollectionAdd> get copyWith => _$ManagedCollectionAddCopyWithImpl<ManagedCollectionAdd>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCollectionAddToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollectionAdd&&(identical(other.id, id) || other.id == id)&&(identical(other.to, to) || other.to == to)&&(identical(other.sourceManga, sourceManga) || other.sourceManga == sourceManga));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,to,sourceManga);
}

@override
String toString() {
    return 'ManagedCollectionChange.add(id: $id, to: $to, sourceManga: $sourceManga)';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionAddCopyWith<$Res> implements $ManagedCollectionChangeCopyWith<$Res> {
  factory $ManagedCollectionAddCopyWith(ManagedCollectionAdd value, $Res Function(ManagedCollectionAdd) _then) = _$ManagedCollectionAddCopyWithImpl;
@override @useResult
$Res call({
 String id, ManagedCollection to, SourceManga sourceManga
});


$ManagedCollectionCopyWith<$Res> get to;@override $SourceMangaCopyWith<$Res> get sourceManga;

}
/// @nodoc
class _$ManagedCollectionAddCopyWithImpl<$Res>
    implements $ManagedCollectionAddCopyWith<$Res> {
  _$ManagedCollectionAddCopyWithImpl(this._self, this._then);

  final ManagedCollectionAdd _self;
  final $Res Function(ManagedCollectionAdd) _then;

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? to = null,Object? sourceManga = null,}) {
  return _then(ManagedCollectionAdd(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as ManagedCollection,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,
  ));
}

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagedCollectionCopyWith<$Res> get to {
  
  return $ManagedCollectionCopyWith<$Res>(_self.to, (value) {
    return _then(_self.copyWith(to: value));
  });
}/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class ManagedCollectionRemove implements ManagedCollectionChange {
  const ManagedCollectionRemove({required this.id, required this.from, required this.sourceManga,  String? $type}): $type = $type ?? 'remove';
  factory ManagedCollectionRemove.fromJson(Map<String, dynamic> json) => _$ManagedCollectionRemoveFromJson(json);

@override final  String id;
 final  ManagedCollection from;
@override final  SourceManga sourceManga;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionRemoveCopyWith<ManagedCollectionRemove> get copyWith => _$ManagedCollectionRemoveCopyWithImpl<ManagedCollectionRemove>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCollectionRemoveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollectionRemove&&(identical(other.id, id) || other.id == id)&&(identical(other.from, from) || other.from == from)&&(identical(other.sourceManga, sourceManga) || other.sourceManga == sourceManga));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,from,sourceManga);
}

@override
String toString() {
    return 'ManagedCollectionChange.remove(id: $id, from: $from, sourceManga: $sourceManga)';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionRemoveCopyWith<$Res> implements $ManagedCollectionChangeCopyWith<$Res> {
  factory $ManagedCollectionRemoveCopyWith(ManagedCollectionRemove value, $Res Function(ManagedCollectionRemove) _then) = _$ManagedCollectionRemoveCopyWithImpl;
@override @useResult
$Res call({
 String id, ManagedCollection from, SourceManga sourceManga
});


$ManagedCollectionCopyWith<$Res> get from;@override $SourceMangaCopyWith<$Res> get sourceManga;

}
/// @nodoc
class _$ManagedCollectionRemoveCopyWithImpl<$Res>
    implements $ManagedCollectionRemoveCopyWith<$Res> {
  _$ManagedCollectionRemoveCopyWithImpl(this._self, this._then);

  final ManagedCollectionRemove _self;
  final $Res Function(ManagedCollectionRemove) _then;

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? from = null,Object? sourceManga = null,}) {
  return _then(ManagedCollectionRemove(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as ManagedCollection,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,
  ));
}

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagedCollectionCopyWith<$Res> get from {
  
  return $ManagedCollectionCopyWith<$Res>(_self.from, (value) {
    return _then(_self.copyWith(from: value));
  });
}/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class ManagedCollectionMove implements ManagedCollectionChange {
  const ManagedCollectionMove({required this.id, required this.from, required this.to, required this.sourceManga,  String? $type}): $type = $type ?? 'move';
  factory ManagedCollectionMove.fromJson(Map<String, dynamic> json) => _$ManagedCollectionMoveFromJson(json);

@override final  String id;
 final  ManagedCollection from;
 final  ManagedCollection to;
@override final  SourceManga sourceManga;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionMoveCopyWith<ManagedCollectionMove> get copyWith => _$ManagedCollectionMoveCopyWithImpl<ManagedCollectionMove>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCollectionMoveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollectionMove&&(identical(other.id, id) || other.id == id)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.sourceManga, sourceManga) || other.sourceManga == sourceManga));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,from,to,sourceManga);
}

@override
String toString() {
    return 'ManagedCollectionChange.move(id: $id, from: $from, to: $to, sourceManga: $sourceManga)';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionMoveCopyWith<$Res> implements $ManagedCollectionChangeCopyWith<$Res> {
  factory $ManagedCollectionMoveCopyWith(ManagedCollectionMove value, $Res Function(ManagedCollectionMove) _then) = _$ManagedCollectionMoveCopyWithImpl;
@override @useResult
$Res call({
 String id, ManagedCollection from, ManagedCollection to, SourceManga sourceManga
});


$ManagedCollectionCopyWith<$Res> get from;$ManagedCollectionCopyWith<$Res> get to;@override $SourceMangaCopyWith<$Res> get sourceManga;

}
/// @nodoc
class _$ManagedCollectionMoveCopyWithImpl<$Res>
    implements $ManagedCollectionMoveCopyWith<$Res> {
  _$ManagedCollectionMoveCopyWithImpl(this._self, this._then);

  final ManagedCollectionMove _self;
  final $Res Function(ManagedCollectionMove) _then;

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? from = null,Object? to = null,Object? sourceManga = null,}) {
  return _then(ManagedCollectionMove(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as ManagedCollection,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as ManagedCollection,sourceManga: null == sourceManga ? _self.sourceManga : sourceManga // ignore: cast_nullable_to_non_nullable
as SourceManga,
  ));
}

/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagedCollectionCopyWith<$Res> get from {
  
  return $ManagedCollectionCopyWith<$Res>(_self.from, (value) {
    return _then(_self.copyWith(from: value));
  });
}/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagedCollectionCopyWith<$Res> get to {
  
  return $ManagedCollectionCopyWith<$Res>(_self.to, (value) {
    return _then(_self.copyWith(to: value));
  });
}/// Create a copy of ManagedCollectionChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceMangaCopyWith<$Res> get sourceManga {
  
  return $SourceMangaCopyWith<$Res>(_self.sourceManga, (value) {
    return _then(_self.copyWith(sourceManga: value));
  });
}
}


/// @nodoc
mixin _$ManagedCollectionChangeFailure {

/// The [ManagedCollectionChange.id] of the change that failed.
 String get changeId; String get reason;
/// Create a copy of ManagedCollectionChangeFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCollectionChangeFailureCopyWith<ManagedCollectionChangeFailure> get copyWith => _$ManagedCollectionChangeFailureCopyWithImpl<ManagedCollectionChangeFailure>(this as ManagedCollectionChangeFailure, _$identity);

  /// Serializes this ManagedCollectionChangeFailure to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagedCollectionChangeFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCollectionChangeFailure&&(identical(other.changeId, _this.changeId) || other.changeId == _this.changeId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagedCollectionChangeFailure;
  return Object.hash(runtimeType,_this.changeId,_this.reason);
}

@override
String toString() {
  final _this = this as ManagedCollectionChangeFailure;
  return 'ManagedCollectionChangeFailure(changeId: ${_this.changeId}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ManagedCollectionChangeFailureCopyWith<$Res>  {
  factory $ManagedCollectionChangeFailureCopyWith(ManagedCollectionChangeFailure value, $Res Function(ManagedCollectionChangeFailure) _then) = _$ManagedCollectionChangeFailureCopyWithImpl;
@useResult
$Res call({
 String changeId, String reason
});




}
/// @nodoc
class _$ManagedCollectionChangeFailureCopyWithImpl<$Res>
    implements $ManagedCollectionChangeFailureCopyWith<$Res> {
  _$ManagedCollectionChangeFailureCopyWithImpl(this._self, this._then);

  final ManagedCollectionChangeFailure _self;
  final $Res Function(ManagedCollectionChangeFailure) _then;

/// Create a copy of ManagedCollectionChangeFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? changeId = null,Object? reason = null,}) {
  return _then(ManagedCollectionChangeFailure(
changeId: null == changeId ? _self.changeId : changeId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ManagedCollectionChangeFailure implements ManagedCollectionChangeFailure {
  const _ManagedCollectionChangeFailure({required this.changeId, this.reason = ''});
  factory _ManagedCollectionChangeFailure.fromJson(Map<String, dynamic> json) => _$ManagedCollectionChangeFailureFromJson(json);

/// The [ManagedCollectionChange.id] of the change that failed.
@override final  String changeId;
@override@JsonKey() final  String reason;

/// Create a copy of ManagedCollectionChangeFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedCollectionChangeFailureCopyWith<_ManagedCollectionChangeFailure> get copyWith => __$ManagedCollectionChangeFailureCopyWithImpl<_ManagedCollectionChangeFailure>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCollectionChangeFailureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedCollectionChangeFailure&&(identical(other.changeId, changeId) || other.changeId == changeId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,changeId,reason);
}

@override
String toString() {
    return 'ManagedCollectionChangeFailure(changeId: $changeId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ManagedCollectionChangeFailureCopyWith<$Res> implements $ManagedCollectionChangeFailureCopyWith<$Res> {
  factory _$ManagedCollectionChangeFailureCopyWith(_ManagedCollectionChangeFailure value, $Res Function(_ManagedCollectionChangeFailure) _then) = __$ManagedCollectionChangeFailureCopyWithImpl;
@override @useResult
$Res call({
 String changeId, String reason
});




}
/// @nodoc
class __$ManagedCollectionChangeFailureCopyWithImpl<$Res>
    implements _$ManagedCollectionChangeFailureCopyWith<$Res> {
  __$ManagedCollectionChangeFailureCopyWithImpl(this._self, this._then);

  final _ManagedCollectionChangeFailure _self;
  final $Res Function(_ManagedCollectionChangeFailure) _then;

/// Create a copy of ManagedCollectionChangeFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? changeId = null,Object? reason = null,}) {
  return _then(_ManagedCollectionChangeFailure(
changeId: null == changeId ? _self.changeId : changeId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PaperbackRequest {

 String get url; String get method; Map<String, String>? get headers; dynamic get body; Map<String, String>? get cookies;
/// Create a copy of PaperbackRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaperbackRequestCopyWith<PaperbackRequest> get copyWith => _$PaperbackRequestCopyWithImpl<PaperbackRequest>(this as PaperbackRequest, _$identity);

  /// Serializes this PaperbackRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaperbackRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaperbackRequest&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.method, _this.method) || other.method == _this.method)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&const DeepCollectionEquality().equals(other.body, _this.body)&&const DeepCollectionEquality().equals(other.cookies, _this.cookies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaperbackRequest;
  return Object.hash(runtimeType,_this.url,_this.method,const DeepCollectionEquality().hash(_this.headers),const DeepCollectionEquality().hash(_this.body),const DeepCollectionEquality().hash(_this.cookies));
}

@override
String toString() {
  final _this = this as PaperbackRequest;
  return 'PaperbackRequest(url: ${_this.url}, method: ${_this.method}, headers: ${_this.headers}, body: ${_this.body}, cookies: ${_this.cookies})';
}


}

/// @nodoc
abstract mixin class $PaperbackRequestCopyWith<$Res>  {
  factory $PaperbackRequestCopyWith(PaperbackRequest value, $Res Function(PaperbackRequest) _then) = _$PaperbackRequestCopyWithImpl;
@useResult
$Res call({
 String url, String method, Map<String, String>? headers, dynamic body, Map<String, String>? cookies
});




}
/// @nodoc
class _$PaperbackRequestCopyWithImpl<$Res>
    implements $PaperbackRequestCopyWith<$Res> {
  _$PaperbackRequestCopyWithImpl(this._self, this._then);

  final PaperbackRequest _self;
  final $Res Function(PaperbackRequest) _then;

/// Create a copy of PaperbackRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? method = null,Object? headers = freezed,Object? body = freezed,Object? cookies = freezed,}) {
  return _then(PaperbackRequest(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,headers: freezed == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as dynamic,cookies: freezed == cookies ? _self.cookies : cookies // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PaperbackRequest implements PaperbackRequest {
  const _PaperbackRequest({required this.url, required this.method,  Map<String, String>? headers, this.body,  Map<String, String>? cookies}): _headers = headers,_cookies = cookies;
  factory _PaperbackRequest.fromJson(Map<String, dynamic> json) => _$PaperbackRequestFromJson(json);

@override final  String url;
@override final  String method;
 final  Map<String, String>? _headers;
@override Map<String, String>? get headers {
  final value = _headers;
  if (value == null) return null;
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  dynamic body;
 final  Map<String, String>? _cookies;
@override Map<String, String>? get cookies {
  final value = _cookies;
  if (value == null) return null;
  if (_cookies is EqualUnmodifiableMapView) return _cookies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of PaperbackRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaperbackRequestCopyWith<_PaperbackRequest> get copyWith => __$PaperbackRequestCopyWithImpl<_PaperbackRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaperbackRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaperbackRequest&&(identical(other.url, url) || other.url == url)&&(identical(other.method, method) || other.method == method)&&const DeepCollectionEquality().equals(other.headers, _headers)&&const DeepCollectionEquality().equals(other.body, body)&&const DeepCollectionEquality().equals(other.cookies, _cookies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,method,const DeepCollectionEquality().hash(_headers),const DeepCollectionEquality().hash(body),const DeepCollectionEquality().hash(_cookies));
}

@override
String toString() {
    return 'PaperbackRequest(url: $url, method: $method, headers: $headers, body: $body, cookies: $cookies)';
}


}

/// @nodoc
abstract mixin class _$PaperbackRequestCopyWith<$Res> implements $PaperbackRequestCopyWith<$Res> {
  factory _$PaperbackRequestCopyWith(_PaperbackRequest value, $Res Function(_PaperbackRequest) _then) = __$PaperbackRequestCopyWithImpl;
@override @useResult
$Res call({
 String url, String method, Map<String, String>? headers, dynamic body, Map<String, String>? cookies
});




}
/// @nodoc
class __$PaperbackRequestCopyWithImpl<$Res>
    implements _$PaperbackRequestCopyWith<$Res> {
  __$PaperbackRequestCopyWithImpl(this._self, this._then);

  final _PaperbackRequest _self;
  final $Res Function(_PaperbackRequest) _then;

/// Create a copy of PaperbackRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? method = null,Object? headers = freezed,Object? body = freezed,Object? cookies = freezed,}) {
  return _then(_PaperbackRequest(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,headers: freezed == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as dynamic,cookies: freezed == cookies ? _self._cookies : cookies // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}

ChapterDetails _$ChapterDetailsFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'html':
          return HtmlChapterDetails.fromJson(
            json
          );
                case 'file':
          return FileChapterDetails.fromJson(
            json
          );
        
          default:
            return ImageChapterDetails.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$ChapterDetails {

 String get id; String get mangaId;
/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterDetailsCopyWith<ChapterDetails> get copyWith => _$ChapterDetailsCopyWithImpl<ChapterDetails>(this as ChapterDetails, _$identity);

  /// Serializes this ChapterDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChapterDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChapterDetails&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.mangaId, _this.mangaId) || other.mangaId == _this.mangaId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChapterDetails;
  return Object.hash(runtimeType,_this.id,_this.mangaId);
}

@override
String toString() {
  final _this = this as ChapterDetails;
  return 'ChapterDetails(id: ${_this.id}, mangaId: ${_this.mangaId})';
}


}

/// @nodoc
abstract mixin class $ChapterDetailsCopyWith<$Res>  {
  factory $ChapterDetailsCopyWith(ChapterDetails value, $Res Function(ChapterDetails) _then) = _$ChapterDetailsCopyWithImpl;
@useResult
$Res call({
 String id, String mangaId
});




}
/// @nodoc
class _$ChapterDetailsCopyWithImpl<$Res>
    implements $ChapterDetailsCopyWith<$Res> {
  _$ChapterDetailsCopyWithImpl(this._self, this._then);

  final ChapterDetails _self;
  final $Res Function(ChapterDetails) _then;

/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? mangaId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class ImageChapterDetails implements ChapterDetails {
  const ImageChapterDetails({required this.id, required this.mangaId, required  List<String> pages,  String? $type}): _pages = pages,$type = $type ?? 'images';
  factory ImageChapterDetails.fromJson(Map<String, dynamic> json) => _$ImageChapterDetailsFromJson(json);

@override final  String id;
@override final  String mangaId;
 final  List<String> _pages;
 List<String> get pages {
  if (_pages is EqualUnmodifiableListView) return _pages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pages);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageChapterDetailsCopyWith<ImageChapterDetails> get copyWith => _$ImageChapterDetailsCopyWithImpl<ImageChapterDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageChapterDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageChapterDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&const DeepCollectionEquality().equals(other.pages, _pages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,mangaId,const DeepCollectionEquality().hash(_pages));
}

@override
String toString() {
    return 'ChapterDetails.images(id: $id, mangaId: $mangaId, pages: $pages)';
}


}

/// @nodoc
abstract mixin class $ImageChapterDetailsCopyWith<$Res> implements $ChapterDetailsCopyWith<$Res> {
  factory $ImageChapterDetailsCopyWith(ImageChapterDetails value, $Res Function(ImageChapterDetails) _then) = _$ImageChapterDetailsCopyWithImpl;
@override @useResult
$Res call({
 String id, String mangaId, List<String> pages
});




}
/// @nodoc
class _$ImageChapterDetailsCopyWithImpl<$Res>
    implements $ImageChapterDetailsCopyWith<$Res> {
  _$ImageChapterDetailsCopyWithImpl(this._self, this._then);

  final ImageChapterDetails _self;
  final $Res Function(ImageChapterDetails) _then;

/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mangaId = null,Object? pages = null,}) {
  return _then(ImageChapterDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,pages: null == pages ? _self._pages : pages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class HtmlChapterDetails implements ChapterDetails {
  const HtmlChapterDetails({required this.id, required this.mangaId, required this.html,  String? $type}): $type = $type ?? 'html';
  factory HtmlChapterDetails.fromJson(Map<String, dynamic> json) => _$HtmlChapterDetailsFromJson(json);

@override final  String id;
@override final  String mangaId;
 final  String html;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HtmlChapterDetailsCopyWith<HtmlChapterDetails> get copyWith => _$HtmlChapterDetailsCopyWithImpl<HtmlChapterDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HtmlChapterDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HtmlChapterDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.html, html) || other.html == html));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,mangaId,html);
}

@override
String toString() {
    return 'ChapterDetails.html(id: $id, mangaId: $mangaId, html: $html)';
}


}

/// @nodoc
abstract mixin class $HtmlChapterDetailsCopyWith<$Res> implements $ChapterDetailsCopyWith<$Res> {
  factory $HtmlChapterDetailsCopyWith(HtmlChapterDetails value, $Res Function(HtmlChapterDetails) _then) = _$HtmlChapterDetailsCopyWithImpl;
@override @useResult
$Res call({
 String id, String mangaId, String html
});




}
/// @nodoc
class _$HtmlChapterDetailsCopyWithImpl<$Res>
    implements $HtmlChapterDetailsCopyWith<$Res> {
  _$HtmlChapterDetailsCopyWithImpl(this._self, this._then);

  final HtmlChapterDetails _self;
  final $Res Function(HtmlChapterDetails) _then;

/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mangaId = null,Object? html = null,}) {
  return _then(HtmlChapterDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FileChapterDetails implements ChapterDetails {
  const FileChapterDetails({required this.id, required this.mangaId, required this.format, required this.request,  String? $type}): $type = $type ?? 'file';
  factory FileChapterDetails.fromJson(Map<String, dynamic> json) => _$FileChapterDetailsFromJson(json);

@override final  String id;
@override final  String mangaId;
 final  ChapterFileFormat format;
 final  PaperbackRequest request;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FileChapterDetailsCopyWith<FileChapterDetails> get copyWith => _$FileChapterDetailsCopyWithImpl<FileChapterDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FileChapterDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FileChapterDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.format, format) || other.format == format)&&(identical(other.request, request) || other.request == request));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,mangaId,format,request);
}

@override
String toString() {
    return 'ChapterDetails.file(id: $id, mangaId: $mangaId, format: $format, request: $request)';
}


}

/// @nodoc
abstract mixin class $FileChapterDetailsCopyWith<$Res> implements $ChapterDetailsCopyWith<$Res> {
  factory $FileChapterDetailsCopyWith(FileChapterDetails value, $Res Function(FileChapterDetails) _then) = _$FileChapterDetailsCopyWithImpl;
@override @useResult
$Res call({
 String id, String mangaId, ChapterFileFormat format, PaperbackRequest request
});


$PaperbackRequestCopyWith<$Res> get request;

}
/// @nodoc
class _$FileChapterDetailsCopyWithImpl<$Res>
    implements $FileChapterDetailsCopyWith<$Res> {
  _$FileChapterDetailsCopyWithImpl(this._self, this._then);

  final FileChapterDetails _self;
  final $Res Function(FileChapterDetails) _then;

/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mangaId = null,Object? format = null,Object? request = null,}) {
  return _then(FileChapterDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as ChapterFileFormat,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as PaperbackRequest,
  ));
}

/// Create a copy of ChapterDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaperbackRequestCopyWith<$Res> get request {
  
  return $PaperbackRequestCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}


/// @nodoc
mixin _$DiscoverSection {

 String get id; String get title; String? get subtitle;@DiscoverSectionTypeParser() DiscoverSectionType get type;
/// Create a copy of DiscoverSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoverSectionCopyWith<DiscoverSection> get copyWith => _$DiscoverSectionCopyWithImpl<DiscoverSection>(this as DiscoverSection, _$identity);

  /// Serializes this DiscoverSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DiscoverSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoverSection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DiscoverSection;
  return Object.hash(runtimeType,_this.id,_this.title,_this.subtitle,_this.type);
}

@override
String toString() {
  final _this = this as DiscoverSection;
  return 'DiscoverSection(id: ${_this.id}, title: ${_this.title}, subtitle: ${_this.subtitle}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $DiscoverSectionCopyWith<$Res>  {
  factory $DiscoverSectionCopyWith(DiscoverSection value, $Res Function(DiscoverSection) _then) = _$DiscoverSectionCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? subtitle,@DiscoverSectionTypeParser() DiscoverSectionType type
});




}
/// @nodoc
class _$DiscoverSectionCopyWithImpl<$Res>
    implements $DiscoverSectionCopyWith<$Res> {
  _$DiscoverSectionCopyWithImpl(this._self, this._then);

  final DiscoverSection _self;
  final $Res Function(DiscoverSection) _then;

/// Create a copy of DiscoverSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subtitle = freezed,Object? type = null,}) {
  return _then(DiscoverSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DiscoverSectionType,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _DiscoverSection implements DiscoverSection {
  const _DiscoverSection({required this.id, required this.title, this.subtitle, @DiscoverSectionTypeParser() required this.type});
  factory _DiscoverSection.fromJson(Map<String, dynamic> json) => _$DiscoverSectionFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? subtitle;
@override@DiscoverSectionTypeParser() final  DiscoverSectionType type;

/// Create a copy of DiscoverSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoverSectionCopyWith<_DiscoverSection> get copyWith => __$DiscoverSectionCopyWithImpl<_DiscoverSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiscoverSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoverSection&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subtitle,type);
}

@override
String toString() {
    return 'DiscoverSection(id: $id, title: $title, subtitle: $subtitle, type: $type)';
}


}

/// @nodoc
abstract mixin class _$DiscoverSectionCopyWith<$Res> implements $DiscoverSectionCopyWith<$Res> {
  factory _$DiscoverSectionCopyWith(_DiscoverSection value, $Res Function(_DiscoverSection) _then) = __$DiscoverSectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? subtitle,@DiscoverSectionTypeParser() DiscoverSectionType type
});




}
/// @nodoc
class __$DiscoverSectionCopyWithImpl<$Res>
    implements _$DiscoverSectionCopyWith<$Res> {
  __$DiscoverSectionCopyWithImpl(this._self, this._then);

  final _DiscoverSection _self;
  final $Res Function(_DiscoverSection) _then;

/// Create a copy of DiscoverSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = freezed,Object? type = null,}) {
  return _then(_DiscoverSection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DiscoverSectionType,
  ));
}


}

DiscoverSectionItem _$DiscoverSectionItemFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'genresCarouselItem':
          return GenresCarouselItem.fromJson(
            json
          );
                case 'chapterUpdatesCarouselItem':
          return ChapterUpdatesCarouselItem.fromJson(
            json
          );
                case 'prominentCarouselItem':
          return ProminentCarouselItem.fromJson(
            json
          );
                case 'simpleCarouselItem':
          return SimpleCarouselItem.fromJson(
            json
          );
                case 'featuredCarouselItem':
          return FeaturedCarouselItem.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'DiscoverSectionItem',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$DiscoverSectionItem {

 dynamic get metadata;@NullableContentRatingParser() ContentRating? get contentRating;
/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoverSectionItemCopyWith<DiscoverSectionItem> get copyWith => _$DiscoverSectionItemCopyWithImpl<DiscoverSectionItem>(this as DiscoverSectionItem, _$identity);

  /// Serializes this DiscoverSectionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DiscoverSectionItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoverSectionItem&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.contentRating, _this.contentRating) || other.contentRating == _this.contentRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DiscoverSectionItem;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.metadata),_this.contentRating);
}

@override
String toString() {
  final _this = this as DiscoverSectionItem;
  return 'DiscoverSectionItem(metadata: ${_this.metadata}, contentRating: ${_this.contentRating})';
}


}

/// @nodoc
abstract mixin class $DiscoverSectionItemCopyWith<$Res>  {
  factory $DiscoverSectionItemCopyWith(DiscoverSectionItem value, $Res Function(DiscoverSectionItem) _then) = _$DiscoverSectionItemCopyWithImpl;
@useResult
$Res call({
 dynamic metadata,@NullableContentRatingParser() ContentRating? contentRating
});




}
/// @nodoc
class _$DiscoverSectionItemCopyWithImpl<$Res>
    implements $DiscoverSectionItemCopyWith<$Res> {
  _$DiscoverSectionItemCopyWithImpl(this._self, this._then);

  final DiscoverSectionItem _self;
  final $Res Function(DiscoverSectionItem) _then;

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? metadata = freezed,Object? contentRating = freezed,}) {
  return _then(_self.copyWith(
metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,contentRating: freezed == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class GenresCarouselItem implements DiscoverSectionItem {
  const GenresCarouselItem({required this.searchQuery, required this.name, this.metadata, @NullableContentRatingParser() this.contentRating,  String? $type}): $type = $type ?? 'genresCarouselItem';
  factory GenresCarouselItem.fromJson(Map<String, dynamic> json) => _$GenresCarouselItemFromJson(json);

 final  SearchQuery searchQuery;
 final  String name;
@override final  dynamic metadata;
@override@NullableContentRatingParser() final  ContentRating? contentRating;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenresCarouselItemCopyWith<GenresCarouselItem> get copyWith => _$GenresCarouselItemCopyWithImpl<GenresCarouselItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenresCarouselItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GenresCarouselItem&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,searchQuery,name,const DeepCollectionEquality().hash(metadata),contentRating);
}

@override
String toString() {
    return 'DiscoverSectionItem.genresCarouselItem(searchQuery: $searchQuery, name: $name, metadata: $metadata, contentRating: $contentRating)';
}


}

/// @nodoc
abstract mixin class $GenresCarouselItemCopyWith<$Res> implements $DiscoverSectionItemCopyWith<$Res> {
  factory $GenresCarouselItemCopyWith(GenresCarouselItem value, $Res Function(GenresCarouselItem) _then) = _$GenresCarouselItemCopyWithImpl;
@override @useResult
$Res call({
 SearchQuery searchQuery, String name, dynamic metadata,@NullableContentRatingParser() ContentRating? contentRating
});


$SearchQueryCopyWith<$Res> get searchQuery;

}
/// @nodoc
class _$GenresCarouselItemCopyWithImpl<$Res>
    implements $GenresCarouselItemCopyWith<$Res> {
  _$GenresCarouselItemCopyWithImpl(this._self, this._then);

  final GenresCarouselItem _self;
  final $Res Function(GenresCarouselItem) _then;

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? searchQuery = null,Object? name = null,Object? metadata = freezed,Object? contentRating = freezed,}) {
  return _then(GenresCarouselItem(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as SearchQuery,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,contentRating: freezed == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating?,
  ));
}

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchQueryCopyWith<$Res> get searchQuery {
  
  return $SearchQueryCopyWith<$Res>(_self.searchQuery, (value) {
    return _then(_self.copyWith(searchQuery: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class ChapterUpdatesCarouselItem implements DiscoverSectionItem {
  const ChapterUpdatesCarouselItem({required this.mangaId, @LenientStringParser() required this.chapterId, required this.imageUrl, required this.title, this.subtitle, @NullableTimestampSerializer() this.publishDate, this.metadata, @NullableContentRatingParser() this.contentRating,  String? $type}): $type = $type ?? 'chapterUpdatesCarouselItem';
  factory ChapterUpdatesCarouselItem.fromJson(Map<String, dynamic> json) => _$ChapterUpdatesCarouselItemFromJson(json);

 final  String mangaId;
@LenientStringParser() final  String chapterId;
 final  String imageUrl;
 final  String title;
 final  String? subtitle;
@NullableTimestampSerializer() final  DateTime? publishDate;
@override final  dynamic metadata;
@override@NullableContentRatingParser() final  ContentRating? contentRating;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterUpdatesCarouselItemCopyWith<ChapterUpdatesCarouselItem> get copyWith => _$ChapterUpdatesCarouselItemCopyWithImpl<ChapterUpdatesCarouselItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChapterUpdatesCarouselItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChapterUpdatesCarouselItem&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.chapterId, chapterId) || other.chapterId == chapterId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.publishDate, publishDate) || other.publishDate == publishDate)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mangaId,chapterId,imageUrl,title,subtitle,publishDate,const DeepCollectionEquality().hash(metadata),contentRating);
}

@override
String toString() {
    return 'DiscoverSectionItem.chapterUpdatesCarouselItem(mangaId: $mangaId, chapterId: $chapterId, imageUrl: $imageUrl, title: $title, subtitle: $subtitle, publishDate: $publishDate, metadata: $metadata, contentRating: $contentRating)';
}


}

/// @nodoc
abstract mixin class $ChapterUpdatesCarouselItemCopyWith<$Res> implements $DiscoverSectionItemCopyWith<$Res> {
  factory $ChapterUpdatesCarouselItemCopyWith(ChapterUpdatesCarouselItem value, $Res Function(ChapterUpdatesCarouselItem) _then) = _$ChapterUpdatesCarouselItemCopyWithImpl;
@override @useResult
$Res call({
 String mangaId,@LenientStringParser() String chapterId, String imageUrl, String title, String? subtitle,@NullableTimestampSerializer() DateTime? publishDate, dynamic metadata,@NullableContentRatingParser() ContentRating? contentRating
});




}
/// @nodoc
class _$ChapterUpdatesCarouselItemCopyWithImpl<$Res>
    implements $ChapterUpdatesCarouselItemCopyWith<$Res> {
  _$ChapterUpdatesCarouselItemCopyWithImpl(this._self, this._then);

  final ChapterUpdatesCarouselItem _self;
  final $Res Function(ChapterUpdatesCarouselItem) _then;

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mangaId = null,Object? chapterId = null,Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,Object? publishDate = freezed,Object? metadata = freezed,Object? contentRating = freezed,}) {
  return _then(ChapterUpdatesCarouselItem(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,chapterId: null == chapterId ? _self.chapterId : chapterId // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,publishDate: freezed == publishDate ? _self.publishDate : publishDate // ignore: cast_nullable_to_non_nullable
as DateTime?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,contentRating: freezed == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ProminentCarouselItem implements DiscoverSectionItem {
  const ProminentCarouselItem({required this.mangaId, required this.imageUrl, required this.title, this.subtitle, this.metadata, @NullableContentRatingParser() this.contentRating,  String? $type}): $type = $type ?? 'prominentCarouselItem';
  factory ProminentCarouselItem.fromJson(Map<String, dynamic> json) => _$ProminentCarouselItemFromJson(json);

 final  String mangaId;
 final  String imageUrl;
 final  String title;
 final  String? subtitle;
@override final  dynamic metadata;
@override@NullableContentRatingParser() final  ContentRating? contentRating;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProminentCarouselItemCopyWith<ProminentCarouselItem> get copyWith => _$ProminentCarouselItemCopyWithImpl<ProminentCarouselItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProminentCarouselItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProminentCarouselItem&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mangaId,imageUrl,title,subtitle,const DeepCollectionEquality().hash(metadata),contentRating);
}

@override
String toString() {
    return 'DiscoverSectionItem.prominentCarouselItem(mangaId: $mangaId, imageUrl: $imageUrl, title: $title, subtitle: $subtitle, metadata: $metadata, contentRating: $contentRating)';
}


}

/// @nodoc
abstract mixin class $ProminentCarouselItemCopyWith<$Res> implements $DiscoverSectionItemCopyWith<$Res> {
  factory $ProminentCarouselItemCopyWith(ProminentCarouselItem value, $Res Function(ProminentCarouselItem) _then) = _$ProminentCarouselItemCopyWithImpl;
@override @useResult
$Res call({
 String mangaId, String imageUrl, String title, String? subtitle, dynamic metadata,@NullableContentRatingParser() ContentRating? contentRating
});




}
/// @nodoc
class _$ProminentCarouselItemCopyWithImpl<$Res>
    implements $ProminentCarouselItemCopyWith<$Res> {
  _$ProminentCarouselItemCopyWithImpl(this._self, this._then);

  final ProminentCarouselItem _self;
  final $Res Function(ProminentCarouselItem) _then;

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mangaId = null,Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,Object? metadata = freezed,Object? contentRating = freezed,}) {
  return _then(ProminentCarouselItem(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,contentRating: freezed == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SimpleCarouselItem implements DiscoverSectionItem {
  const SimpleCarouselItem({required this.mangaId, required this.imageUrl, required this.title, this.subtitle, this.metadata, @NullableContentRatingParser() this.contentRating,  String? $type}): $type = $type ?? 'simpleCarouselItem';
  factory SimpleCarouselItem.fromJson(Map<String, dynamic> json) => _$SimpleCarouselItemFromJson(json);

 final  String mangaId;
 final  String imageUrl;
 final  String title;
 final  String? subtitle;
@override final  dynamic metadata;
@override@NullableContentRatingParser() final  ContentRating? contentRating;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimpleCarouselItemCopyWith<SimpleCarouselItem> get copyWith => _$SimpleCarouselItemCopyWithImpl<SimpleCarouselItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimpleCarouselItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SimpleCarouselItem&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mangaId,imageUrl,title,subtitle,const DeepCollectionEquality().hash(metadata),contentRating);
}

@override
String toString() {
    return 'DiscoverSectionItem.simpleCarouselItem(mangaId: $mangaId, imageUrl: $imageUrl, title: $title, subtitle: $subtitle, metadata: $metadata, contentRating: $contentRating)';
}


}

/// @nodoc
abstract mixin class $SimpleCarouselItemCopyWith<$Res> implements $DiscoverSectionItemCopyWith<$Res> {
  factory $SimpleCarouselItemCopyWith(SimpleCarouselItem value, $Res Function(SimpleCarouselItem) _then) = _$SimpleCarouselItemCopyWithImpl;
@override @useResult
$Res call({
 String mangaId, String imageUrl, String title, String? subtitle, dynamic metadata,@NullableContentRatingParser() ContentRating? contentRating
});




}
/// @nodoc
class _$SimpleCarouselItemCopyWithImpl<$Res>
    implements $SimpleCarouselItemCopyWith<$Res> {
  _$SimpleCarouselItemCopyWithImpl(this._self, this._then);

  final SimpleCarouselItem _self;
  final $Res Function(SimpleCarouselItem) _then;

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mangaId = null,Object? imageUrl = null,Object? title = null,Object? subtitle = freezed,Object? metadata = freezed,Object? contentRating = freezed,}) {
  return _then(SimpleCarouselItem(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,contentRating: freezed == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FeaturedCarouselItem implements DiscoverSectionItem {
  const FeaturedCarouselItem({required this.mangaId, required this.imageUrl, required this.title, this.supertitle, this.summary,  List<InfoItem>? infoItems, this.metadata, @NullableContentRatingParser() this.contentRating,  String? $type}): _infoItems = infoItems,$type = $type ?? 'featuredCarouselItem';
  factory FeaturedCarouselItem.fromJson(Map<String, dynamic> json) => _$FeaturedCarouselItemFromJson(json);

 final  String mangaId;
 final  String imageUrl;
 final  String title;
 final  String? supertitle;
 final  String? summary;
 final  List<InfoItem>? _infoItems;
 List<InfoItem>? get infoItems {
  final value = _infoItems;
  if (value == null) return null;
  if (_infoItems is EqualUnmodifiableListView) return _infoItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  dynamic metadata;
@override@NullableContentRatingParser() final  ContentRating? contentRating;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeaturedCarouselItemCopyWith<FeaturedCarouselItem> get copyWith => _$FeaturedCarouselItemCopyWithImpl<FeaturedCarouselItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeaturedCarouselItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeaturedCarouselItem&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.supertitle, supertitle) || other.supertitle == supertitle)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.infoItems, _infoItems)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contentRating, contentRating) || other.contentRating == contentRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mangaId,imageUrl,title,supertitle,summary,const DeepCollectionEquality().hash(_infoItems),const DeepCollectionEquality().hash(metadata),contentRating);
}

@override
String toString() {
    return 'DiscoverSectionItem.featuredCarouselItem(mangaId: $mangaId, imageUrl: $imageUrl, title: $title, supertitle: $supertitle, summary: $summary, infoItems: $infoItems, metadata: $metadata, contentRating: $contentRating)';
}


}

/// @nodoc
abstract mixin class $FeaturedCarouselItemCopyWith<$Res> implements $DiscoverSectionItemCopyWith<$Res> {
  factory $FeaturedCarouselItemCopyWith(FeaturedCarouselItem value, $Res Function(FeaturedCarouselItem) _then) = _$FeaturedCarouselItemCopyWithImpl;
@override @useResult
$Res call({
 String mangaId, String imageUrl, String title, String? supertitle, String? summary, List<InfoItem>? infoItems, dynamic metadata,@NullableContentRatingParser() ContentRating? contentRating
});




}
/// @nodoc
class _$FeaturedCarouselItemCopyWithImpl<$Res>
    implements $FeaturedCarouselItemCopyWith<$Res> {
  _$FeaturedCarouselItemCopyWithImpl(this._self, this._then);

  final FeaturedCarouselItem _self;
  final $Res Function(FeaturedCarouselItem) _then;

/// Create a copy of DiscoverSectionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mangaId = null,Object? imageUrl = null,Object? title = null,Object? supertitle = freezed,Object? summary = freezed,Object? infoItems = freezed,Object? metadata = freezed,Object? contentRating = freezed,}) {
  return _then(FeaturedCarouselItem(
mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,supertitle: freezed == supertitle ? _self.supertitle : supertitle // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,infoItems: freezed == infoItems ? _self._infoItems : infoItems // ignore: cast_nullable_to_non_nullable
as List<InfoItem>?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as dynamic,contentRating: freezed == contentRating ? _self.contentRating : contentRating // ignore: cast_nullable_to_non_nullable
as ContentRating?,
  ));
}


}


/// @nodoc
mixin _$InfoItem {

 String get symbol; String get text;
/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoItemCopyWith<InfoItem> get copyWith => _$InfoItemCopyWithImpl<InfoItem>(this as InfoItem, _$identity);

  /// Serializes this InfoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoItem&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfoItem;
  return Object.hash(runtimeType,_this.symbol,_this.text);
}

@override
String toString() {
  final _this = this as InfoItem;
  return 'InfoItem(symbol: ${_this.symbol}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $InfoItemCopyWith<$Res>  {
  factory $InfoItemCopyWith(InfoItem value, $Res Function(InfoItem) _then) = _$InfoItemCopyWithImpl;
@useResult
$Res call({
 String symbol, String text
});




}
/// @nodoc
class _$InfoItemCopyWithImpl<$Res>
    implements $InfoItemCopyWith<$Res> {
  _$InfoItemCopyWithImpl(this._self, this._then);

  final InfoItem _self;
  final $Res Function(InfoItem) _then;

/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? symbol = null,Object? text = null,}) {
  return _then(InfoItem(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _InfoItem implements InfoItem {
  const _InfoItem({required this.symbol, required this.text});
  factory _InfoItem.fromJson(Map<String, dynamic> json) => _$InfoItemFromJson(json);

@override final  String symbol;
@override final  String text;

/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoItemCopyWith<_InfoItem> get copyWith => __$InfoItemCopyWithImpl<_InfoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoItem&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,symbol,text);
}

@override
String toString() {
    return 'InfoItem(symbol: $symbol, text: $text)';
}


}

/// @nodoc
abstract mixin class _$InfoItemCopyWith<$Res> implements $InfoItemCopyWith<$Res> {
  factory _$InfoItemCopyWith(_InfoItem value, $Res Function(_InfoItem) _then) = __$InfoItemCopyWithImpl;
@override @useResult
$Res call({
 String symbol, String text
});




}
/// @nodoc
class __$InfoItemCopyWithImpl<$Res>
    implements _$InfoItemCopyWith<$Res> {
  __$InfoItemCopyWithImpl(this._self, this._then);

  final _InfoItem _self;
  final $Res Function(_InfoItem) _then;

/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? symbol = null,Object? text = null,}) {
  return _then(_InfoItem(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LabelRowValue {

 String? get text; String? get symbol; RowStyle? get style;
/// Create a copy of LabelRowValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelRowValueCopyWith<LabelRowValue> get copyWith => _$LabelRowValueCopyWithImpl<LabelRowValue>(this as LabelRowValue, _$identity);

  /// Serializes this LabelRowValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LabelRowValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelRowValue&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.style, _this.style) || other.style == _this.style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LabelRowValue;
  return Object.hash(runtimeType,_this.text,_this.symbol,_this.style);
}

@override
String toString() {
  final _this = this as LabelRowValue;
  return 'LabelRowValue(text: ${_this.text}, symbol: ${_this.symbol}, style: ${_this.style})';
}


}

/// @nodoc
abstract mixin class $LabelRowValueCopyWith<$Res>  {
  factory $LabelRowValueCopyWith(LabelRowValue value, $Res Function(LabelRowValue) _then) = _$LabelRowValueCopyWithImpl;
@useResult
$Res call({
 String? text, String? symbol, RowStyle? style
});




}
/// @nodoc
class _$LabelRowValueCopyWithImpl<$Res>
    implements $LabelRowValueCopyWith<$Res> {
  _$LabelRowValueCopyWithImpl(this._self, this._then);

  final LabelRowValue _self;
  final $Res Function(LabelRowValue) _then;

/// Create a copy of LabelRowValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = freezed,Object? symbol = freezed,Object? style = freezed,}) {
  return _then(LabelRowValue(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,symbol: freezed == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String?,style: freezed == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as RowStyle?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _LabelRowValue implements LabelRowValue {
  const _LabelRowValue({this.text, this.symbol, this.style});
  factory _LabelRowValue.fromJson(Map<String, dynamic> json) => _$LabelRowValueFromJson(json);

@override final  String? text;
@override final  String? symbol;
@override final  RowStyle? style;

/// Create a copy of LabelRowValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelRowValueCopyWith<_LabelRowValue> get copyWith => __$LabelRowValueCopyWithImpl<_LabelRowValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabelRowValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelRowValue&&(identical(other.text, text) || other.text == text)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.style, style) || other.style == style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,symbol,style);
}

@override
String toString() {
    return 'LabelRowValue(text: $text, symbol: $symbol, style: $style)';
}


}

/// @nodoc
abstract mixin class _$LabelRowValueCopyWith<$Res> implements $LabelRowValueCopyWith<$Res> {
  factory _$LabelRowValueCopyWith(_LabelRowValue value, $Res Function(_LabelRowValue) _then) = __$LabelRowValueCopyWithImpl;
@override @useResult
$Res call({
 String? text, String? symbol, RowStyle? style
});




}
/// @nodoc
class __$LabelRowValueCopyWithImpl<$Res>
    implements _$LabelRowValueCopyWith<$Res> {
  __$LabelRowValueCopyWithImpl(this._self, this._then);

  final _LabelRowValue _self;
  final $Res Function(_LabelRowValue) _then;

/// Create a copy of LabelRowValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = freezed,Object? symbol = freezed,Object? style = freezed,}) {
  return _then(_LabelRowValue(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,symbol: freezed == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String?,style: freezed == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as RowStyle?,
  ));
}


}

FormItemElement _$FormItemElementFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'labelRow':
          return LabelRowElement.fromJson(
            json
          );
                case 'inputRow':
          return InputRowElement.fromJson(
            json
          );
                case 'toggleRow':
          return ToggleRowElement.fromJson(
            json
          );
                case 'buttonRow':
          return ButtonRowElement.fromJson(
            json
          );
                case 'navigationRow':
          return NavigationRowElement.fromJson(
            json
          );
                case 'stepperRow':
          return StepperRowElement.fromJson(
            json
          );
                case 'oauthButtonRow':
          return OAuthButtonRowElement.fromJson(
            json
          );
                case 'webViewRow':
          return WebViewRowElement.fromJson(
            json
          );
                case 'menuRow':
          return MenuRowElement.fromJson(
            json
          );
        
          default:
            return UnsupportedRowElement.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$FormItemElement {

 String get id; bool get isHidden;/// Keeps the row visible, but dimmed and unresponsive. Sent by
/// extensions built against 1.0.0-alpha.95 or later.
 bool get isDisabled;
/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormItemElementCopyWith<FormItemElement> get copyWith => _$FormItemElementCopyWithImpl<FormItemElement>(this as FormItemElement, _$identity);

  /// Serializes this FormItemElement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FormItemElement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormItemElement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.isDisabled, _this.isDisabled) || other.isDisabled == _this.isDisabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FormItemElement;
  return Object.hash(runtimeType,_this.id,_this.isHidden,_this.isDisabled);
}

@override
String toString() {
  final _this = this as FormItemElement;
  return 'FormItemElement(id: ${_this.id}, isHidden: ${_this.isHidden}, isDisabled: ${_this.isDisabled})';
}


}

/// @nodoc
abstract mixin class $FormItemElementCopyWith<$Res>  {
  factory $FormItemElementCopyWith(FormItemElement value, $Res Function(FormItemElement) _then) = _$FormItemElementCopyWithImpl;
@useResult
$Res call({
 String id, bool isHidden, bool isDisabled
});




}
/// @nodoc
class _$FormItemElementCopyWithImpl<$Res>
    implements $FormItemElementCopyWith<$Res> {
  _$FormItemElementCopyWithImpl(this._self, this._then);

  final FormItemElement _self;
  final $Res Function(FormItemElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class LabelRowElement implements FormItemElement {
  const LabelRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, this.subtitle, @LabelRowValueConverter() this.value, this.style, this.onSelect,  String? $type}): $type = $type ?? 'labelRow';
  factory LabelRowElement.fromJson(Map<String, dynamic> json) => _$LabelRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
/// Keeps the row visible, but dimmed and unresponsive. Sent by
/// extensions built against 1.0.0-alpha.95 or later.
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  String? subtitle;
@LabelRowValueConverter() final  dynamic value;
 final  RowStyle? style;
 final  SelectorID? onSelect;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelRowElementCopyWith<LabelRowElement> get copyWith => _$LabelRowElementCopyWithImpl<LabelRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabelRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.style, style) || other.style == style)&&(identical(other.onSelect, onSelect) || other.onSelect == onSelect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,subtitle,const DeepCollectionEquality().hash(value),style,onSelect);
}

@override
String toString() {
    return 'FormItemElement.labelRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, subtitle: $subtitle, value: $value, style: $style, onSelect: $onSelect)';
}


}

/// @nodoc
abstract mixin class $LabelRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $LabelRowElementCopyWith(LabelRowElement value, $Res Function(LabelRowElement) _then) = _$LabelRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, String? subtitle,@LabelRowValueConverter() dynamic value, RowStyle? style, SelectorID? onSelect
});




}
/// @nodoc
class _$LabelRowElementCopyWithImpl<$Res>
    implements $LabelRowElementCopyWith<$Res> {
  _$LabelRowElementCopyWithImpl(this._self, this._then);

  final LabelRowElement _self;
  final $Res Function(LabelRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? subtitle = freezed,Object? value = freezed,Object? style = freezed,Object? onSelect = freezed,}) {
  return _then(LabelRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,style: freezed == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as RowStyle?,onSelect: freezed == onSelect ? _self.onSelect : onSelect // ignore: cast_nullable_to_non_nullable
as SelectorID?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class InputRowElement implements FormItemElement {
  const InputRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, required this.value, this.isSecureEntry, required this.onValueChange,  String? $type}): $type = $type ?? 'inputRow';
  factory InputRowElement.fromJson(Map<String, dynamic> json) => _$InputRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  String value;
 final  bool? isSecureEntry;
 final  SelectorID onValueChange;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InputRowElementCopyWith<InputRowElement> get copyWith => _$InputRowElementCopyWithImpl<InputRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InputRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InputRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.value, value) || other.value == value)&&(identical(other.isSecureEntry, isSecureEntry) || other.isSecureEntry == isSecureEntry)&&(identical(other.onValueChange, onValueChange) || other.onValueChange == onValueChange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,value,isSecureEntry,onValueChange);
}

@override
String toString() {
    return 'FormItemElement.inputRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, value: $value, isSecureEntry: $isSecureEntry, onValueChange: $onValueChange)';
}


}

/// @nodoc
abstract mixin class $InputRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $InputRowElementCopyWith(InputRowElement value, $Res Function(InputRowElement) _then) = _$InputRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, String value, bool? isSecureEntry, SelectorID onValueChange
});




}
/// @nodoc
class _$InputRowElementCopyWithImpl<$Res>
    implements $InputRowElementCopyWith<$Res> {
  _$InputRowElementCopyWithImpl(this._self, this._then);

  final InputRowElement _self;
  final $Res Function(InputRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? value = null,Object? isSecureEntry = freezed,Object? onValueChange = null,}) {
  return _then(InputRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,isSecureEntry: freezed == isSecureEntry ? _self.isSecureEntry : isSecureEntry // ignore: cast_nullable_to_non_nullable
as bool?,onValueChange: null == onValueChange ? _self.onValueChange : onValueChange // ignore: cast_nullable_to_non_nullable
as SelectorID,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToggleRowElement implements FormItemElement {
  const ToggleRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, required this.value, required this.onValueChange,  String? $type}): $type = $type ?? 'toggleRow';
  factory ToggleRowElement.fromJson(Map<String, dynamic> json) => _$ToggleRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  bool value;
 final  SelectorID onValueChange;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleRowElementCopyWith<ToggleRowElement> get copyWith => _$ToggleRowElementCopyWithImpl<ToggleRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToggleRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.value, value) || other.value == value)&&(identical(other.onValueChange, onValueChange) || other.onValueChange == onValueChange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,value,onValueChange);
}

@override
String toString() {
    return 'FormItemElement.toggleRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, value: $value, onValueChange: $onValueChange)';
}


}

/// @nodoc
abstract mixin class $ToggleRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $ToggleRowElementCopyWith(ToggleRowElement value, $Res Function(ToggleRowElement) _then) = _$ToggleRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, bool value, SelectorID onValueChange
});




}
/// @nodoc
class _$ToggleRowElementCopyWithImpl<$Res>
    implements $ToggleRowElementCopyWith<$Res> {
  _$ToggleRowElementCopyWithImpl(this._self, this._then);

  final ToggleRowElement _self;
  final $Res Function(ToggleRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? value = null,Object? onValueChange = null,}) {
  return _then(ToggleRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,onValueChange: null == onValueChange ? _self.onValueChange : onValueChange // ignore: cast_nullable_to_non_nullable
as SelectorID,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ButtonRowElement implements FormItemElement {
  const ButtonRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, required this.onSelect,  String? $type}): $type = $type ?? 'buttonRow';
  factory ButtonRowElement.fromJson(Map<String, dynamic> json) => _$ButtonRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  SelectorID onSelect;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ButtonRowElementCopyWith<ButtonRowElement> get copyWith => _$ButtonRowElementCopyWithImpl<ButtonRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ButtonRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ButtonRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.onSelect, onSelect) || other.onSelect == onSelect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,onSelect);
}

@override
String toString() {
    return 'FormItemElement.buttonRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, onSelect: $onSelect)';
}


}

/// @nodoc
abstract mixin class $ButtonRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $ButtonRowElementCopyWith(ButtonRowElement value, $Res Function(ButtonRowElement) _then) = _$ButtonRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, SelectorID onSelect
});




}
/// @nodoc
class _$ButtonRowElementCopyWithImpl<$Res>
    implements $ButtonRowElementCopyWith<$Res> {
  _$ButtonRowElementCopyWithImpl(this._self, this._then);

  final ButtonRowElement _self;
  final $Res Function(ButtonRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? onSelect = null,}) {
  return _then(ButtonRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,onSelect: null == onSelect ? _self.onSelect : onSelect // ignore: cast_nullable_to_non_nullable
as SelectorID,
  ));
}


}

/// @nodoc
@JsonSerializable()

class NavigationRowElement implements FormItemElement {
  const NavigationRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, this.subtitle, this.value, required this.form,  String? $type}): $type = $type ?? 'navigationRow';
  factory NavigationRowElement.fromJson(Map<String, dynamic> json) => _$NavigationRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  String? subtitle;
 final  String? value;
 final  FormID form;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationRowElementCopyWith<NavigationRowElement> get copyWith => _$NavigationRowElementCopyWithImpl<NavigationRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavigationRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.value, value) || other.value == value)&&(identical(other.form, form) || other.form == form));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,subtitle,value,form);
}

@override
String toString() {
    return 'FormItemElement.navigationRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, subtitle: $subtitle, value: $value, form: $form)';
}


}

/// @nodoc
abstract mixin class $NavigationRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $NavigationRowElementCopyWith(NavigationRowElement value, $Res Function(NavigationRowElement) _then) = _$NavigationRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, String? subtitle, String? value, FormID form
});




}
/// @nodoc
class _$NavigationRowElementCopyWithImpl<$Res>
    implements $NavigationRowElementCopyWith<$Res> {
  _$NavigationRowElementCopyWithImpl(this._self, this._then);

  final NavigationRowElement _self;
  final $Res Function(NavigationRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? subtitle = freezed,Object? value = freezed,Object? form = null,}) {
  return _then(NavigationRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as FormID,
  ));
}


}

/// @nodoc
@JsonSerializable()

class StepperRowElement implements FormItemElement {
  const StepperRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, this.subtitle, required this.value, required this.minValue, required this.maxValue, required this.stepValue, required this.loopOver, required this.onValueChange,  String? $type}): $type = $type ?? 'stepperRow';
  factory StepperRowElement.fromJson(Map<String, dynamic> json) => _$StepperRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  String? subtitle;
 final  num value;
 final  num minValue;
 final  num maxValue;
 final  num stepValue;
 final  bool loopOver;
 final  SelectorID onValueChange;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepperRowElementCopyWith<StepperRowElement> get copyWith => _$StepperRowElementCopyWithImpl<StepperRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StepperRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StepperRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.value, value) || other.value == value)&&(identical(other.minValue, minValue) || other.minValue == minValue)&&(identical(other.maxValue, maxValue) || other.maxValue == maxValue)&&(identical(other.stepValue, stepValue) || other.stepValue == stepValue)&&(identical(other.loopOver, loopOver) || other.loopOver == loopOver)&&(identical(other.onValueChange, onValueChange) || other.onValueChange == onValueChange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,subtitle,value,minValue,maxValue,stepValue,loopOver,onValueChange);
}

@override
String toString() {
    return 'FormItemElement.stepperRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, subtitle: $subtitle, value: $value, minValue: $minValue, maxValue: $maxValue, stepValue: $stepValue, loopOver: $loopOver, onValueChange: $onValueChange)';
}


}

/// @nodoc
abstract mixin class $StepperRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $StepperRowElementCopyWith(StepperRowElement value, $Res Function(StepperRowElement) _then) = _$StepperRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, String? subtitle, num value, num minValue, num maxValue, num stepValue, bool loopOver, SelectorID onValueChange
});




}
/// @nodoc
class _$StepperRowElementCopyWithImpl<$Res>
    implements $StepperRowElementCopyWith<$Res> {
  _$StepperRowElementCopyWithImpl(this._self, this._then);

  final StepperRowElement _self;
  final $Res Function(StepperRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? subtitle = freezed,Object? value = null,Object? minValue = null,Object? maxValue = null,Object? stepValue = null,Object? loopOver = null,Object? onValueChange = null,}) {
  return _then(StepperRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as num,minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as num,maxValue: null == maxValue ? _self.maxValue : maxValue // ignore: cast_nullable_to_non_nullable
as num,stepValue: null == stepValue ? _self.stepValue : stepValue // ignore: cast_nullable_to_non_nullable
as num,loopOver: null == loopOver ? _self.loopOver : loopOver // ignore: cast_nullable_to_non_nullable
as bool,onValueChange: null == onValueChange ? _self.onValueChange : onValueChange // ignore: cast_nullable_to_non_nullable
as SelectorID,
  ));
}


}

/// @nodoc
@JsonSerializable()

class OAuthButtonRowElement implements FormItemElement {
  const OAuthButtonRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, this.subtitle, required this.onSuccess, required this.authorizeEndpoint, required this.responseType, this.clientId, this.redirectUri,  List<String>? scopes,  String? $type}): _scopes = scopes,$type = $type ?? 'oauthButtonRow';
  factory OAuthButtonRowElement.fromJson(Map<String, dynamic> json) => _$OAuthButtonRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  String? subtitle;
 final  SelectorID onSuccess;
 final  String authorizeEndpoint;
 final  OAuthResponseType responseType;
 final  String? clientId;
 final  String? redirectUri;
 final  List<String>? _scopes;
 List<String>? get scopes {
  final value = _scopes;
  if (value == null) return null;
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OAuthButtonRowElementCopyWith<OAuthButtonRowElement> get copyWith => _$OAuthButtonRowElementCopyWithImpl<OAuthButtonRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OAuthButtonRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OAuthButtonRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.authorizeEndpoint, authorizeEndpoint) || other.authorizeEndpoint == authorizeEndpoint)&&(identical(other.responseType, responseType) || other.responseType == responseType)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.redirectUri, redirectUri) || other.redirectUri == redirectUri)&&const DeepCollectionEquality().equals(other.scopes, _scopes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,subtitle,onSuccess,authorizeEndpoint,responseType,clientId,redirectUri,const DeepCollectionEquality().hash(_scopes));
}

@override
String toString() {
    return 'FormItemElement.oauthButtonRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, subtitle: $subtitle, onSuccess: $onSuccess, authorizeEndpoint: $authorizeEndpoint, responseType: $responseType, clientId: $clientId, redirectUri: $redirectUri, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class $OAuthButtonRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $OAuthButtonRowElementCopyWith(OAuthButtonRowElement value, $Res Function(OAuthButtonRowElement) _then) = _$OAuthButtonRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, String? subtitle, SelectorID onSuccess, String authorizeEndpoint, OAuthResponseType responseType, String? clientId, String? redirectUri, List<String>? scopes
});


$OAuthResponseTypeCopyWith<$Res> get responseType;

}
/// @nodoc
class _$OAuthButtonRowElementCopyWithImpl<$Res>
    implements $OAuthButtonRowElementCopyWith<$Res> {
  _$OAuthButtonRowElementCopyWithImpl(this._self, this._then);

  final OAuthButtonRowElement _self;
  final $Res Function(OAuthButtonRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? subtitle = freezed,Object? onSuccess = null,Object? authorizeEndpoint = null,Object? responseType = null,Object? clientId = freezed,Object? redirectUri = freezed,Object? scopes = freezed,}) {
  return _then(OAuthButtonRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as SelectorID,authorizeEndpoint: null == authorizeEndpoint ? _self.authorizeEndpoint : authorizeEndpoint // ignore: cast_nullable_to_non_nullable
as String,responseType: null == responseType ? _self.responseType : responseType // ignore: cast_nullable_to_non_nullable
as OAuthResponseType,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,redirectUri: freezed == redirectUri ? _self.redirectUri : redirectUri // ignore: cast_nullable_to_non_nullable
as String?,scopes: freezed == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OAuthResponseTypeCopyWith<$Res> get responseType {
  
  return $OAuthResponseTypeCopyWith<$Res>(_self.responseType, (value) {
    return _then(_self.copyWith(responseType: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class WebViewRowElement implements FormItemElement {
  const WebViewRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title,  String? $type}): $type = $type ?? 'webViewRow';
  factory WebViewRowElement.fromJson(Map<String, dynamic> json) => _$WebViewRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebViewRowElementCopyWith<WebViewRowElement> get copyWith => _$WebViewRowElementCopyWithImpl<WebViewRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebViewRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WebViewRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title);
}

@override
String toString() {
    return 'FormItemElement.webViewRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title)';
}


}

/// @nodoc
abstract mixin class $WebViewRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $WebViewRowElementCopyWith(WebViewRowElement value, $Res Function(WebViewRowElement) _then) = _$WebViewRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title
});




}
/// @nodoc
class _$WebViewRowElementCopyWithImpl<$Res>
    implements $WebViewRowElementCopyWith<$Res> {
  _$WebViewRowElementCopyWithImpl(this._self, this._then);

  final WebViewRowElement _self;
  final $Res Function(WebViewRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,}) {
  return _then(WebViewRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MenuRowElement implements FormItemElement {
  const MenuRowElement({required this.id, required this.isHidden, this.isDisabled = false, required this.title, this.subtitle, required  List<MenuRowItem> items, this.value, required this.onSelect,  String? $type}): _items = items,$type = $type ?? 'menuRow';
  factory MenuRowElement.fromJson(Map<String, dynamic> json) => _$MenuRowElementFromJson(json);

@override final  String id;
@override final  bool isHidden;
@override@JsonKey() final  bool isDisabled;
 final  String title;
 final  String? subtitle;
 final  List<MenuRowItem> _items;
 List<MenuRowItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  String? value;
 final  SelectorID onSelect;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuRowElementCopyWith<MenuRowElement> get copyWith => _$MenuRowElementCopyWithImpl<MenuRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.value, value) || other.value == value)&&(identical(other.onSelect, onSelect) || other.onSelect == onSelect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled,title,subtitle,const DeepCollectionEquality().hash(_items),value,onSelect);
}

@override
String toString() {
    return 'FormItemElement.menuRow(id: $id, isHidden: $isHidden, isDisabled: $isDisabled, title: $title, subtitle: $subtitle, items: $items, value: $value, onSelect: $onSelect)';
}


}

/// @nodoc
abstract mixin class $MenuRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $MenuRowElementCopyWith(MenuRowElement value, $Res Function(MenuRowElement) _then) = _$MenuRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled, String title, String? subtitle, List<MenuRowItem> items, String? value, SelectorID onSelect
});




}
/// @nodoc
class _$MenuRowElementCopyWithImpl<$Res>
    implements $MenuRowElementCopyWith<$Res> {
  _$MenuRowElementCopyWithImpl(this._self, this._then);

  final MenuRowElement _self;
  final $Res Function(MenuRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,Object? title = null,Object? subtitle = freezed,Object? items = null,Object? value = freezed,Object? onSelect = null,}) {
  return _then(MenuRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MenuRowItem>,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,onSelect: null == onSelect ? _self.onSelect : onSelect // ignore: cast_nullable_to_non_nullable
as SelectorID,
  ));
}


}

/// @nodoc
@JsonSerializable()

class UnsupportedRowElement implements FormItemElement {
  const UnsupportedRowElement({required this.id, this.isHidden = false, this.isDisabled = false,  String? $type}): $type = $type ?? 'unsupported';
  factory UnsupportedRowElement.fromJson(Map<String, dynamic> json) => _$UnsupportedRowElementFromJson(json);

@override final  String id;
@override@JsonKey() final  bool isHidden;
@override@JsonKey() final  bool isDisabled;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnsupportedRowElementCopyWith<UnsupportedRowElement> get copyWith => _$UnsupportedRowElementCopyWithImpl<UnsupportedRowElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnsupportedRowElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnsupportedRowElement&&(identical(other.id, id) || other.id == id)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isDisabled, isDisabled) || other.isDisabled == isDisabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isHidden,isDisabled);
}

@override
String toString() {
    return 'FormItemElement.unsupported(id: $id, isHidden: $isHidden, isDisabled: $isDisabled)';
}


}

/// @nodoc
abstract mixin class $UnsupportedRowElementCopyWith<$Res> implements $FormItemElementCopyWith<$Res> {
  factory $UnsupportedRowElementCopyWith(UnsupportedRowElement value, $Res Function(UnsupportedRowElement) _then) = _$UnsupportedRowElementCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isHidden, bool isDisabled
});




}
/// @nodoc
class _$UnsupportedRowElementCopyWithImpl<$Res>
    implements $UnsupportedRowElementCopyWith<$Res> {
  _$UnsupportedRowElementCopyWithImpl(this._self, this._then);

  final UnsupportedRowElement _self;
  final $Res Function(UnsupportedRowElement) _then;

/// Create a copy of FormItemElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isHidden = null,Object? isDisabled = null,}) {
  return _then(UnsupportedRowElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isDisabled: null == isDisabled ? _self.isDisabled : isDisabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MenuRowItem {

 String get id; String get title;
/// Create a copy of MenuRowItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuRowItemCopyWith<MenuRowItem> get copyWith => _$MenuRowItemCopyWithImpl<MenuRowItem>(this as MenuRowItem, _$identity);

  /// Serializes this MenuRowItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MenuRowItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuRowItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MenuRowItem;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as MenuRowItem;
  return 'MenuRowItem(id: ${_this.id}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $MenuRowItemCopyWith<$Res>  {
  factory $MenuRowItemCopyWith(MenuRowItem value, $Res Function(MenuRowItem) _then) = _$MenuRowItemCopyWithImpl;
@useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class _$MenuRowItemCopyWithImpl<$Res>
    implements $MenuRowItemCopyWith<$Res> {
  _$MenuRowItemCopyWithImpl(this._self, this._then);

  final MenuRowItem _self;
  final $Res Function(MenuRowItem) _then;

/// Create a copy of MenuRowItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,}) {
  return _then(MenuRowItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _MenuRowItem implements MenuRowItem {
  const _MenuRowItem({required this.id, required this.title});
  factory _MenuRowItem.fromJson(Map<String, dynamic> json) => _$MenuRowItemFromJson(json);

@override final  String id;
@override final  String title;

/// Create a copy of MenuRowItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuRowItemCopyWith<_MenuRowItem> get copyWith => __$MenuRowItemCopyWithImpl<_MenuRowItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuRowItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuRowItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'MenuRowItem(id: $id, title: $title)';
}


}

/// @nodoc
abstract mixin class _$MenuRowItemCopyWith<$Res> implements $MenuRowItemCopyWith<$Res> {
  factory _$MenuRowItemCopyWith(_MenuRowItem value, $Res Function(_MenuRowItem) _then) = __$MenuRowItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title
});




}
/// @nodoc
class __$MenuRowItemCopyWithImpl<$Res>
    implements _$MenuRowItemCopyWith<$Res> {
  __$MenuRowItemCopyWithImpl(this._self, this._then);

  final _MenuRowItem _self;
  final $Res Function(_MenuRowItem) _then;

/// Create a copy of MenuRowItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,}) {
  return _then(_MenuRowItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

FormSectionElement _$FormSectionElementFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'listSection':
          return ListSectionElement.fromJson(
            json
          );
        
          default:
            return FlowSectionElement.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$FormSectionElement {

 String get id; String? get header; String? get footer; List<FormItemElement> get items;
/// Create a copy of FormSectionElement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormSectionElementCopyWith<FormSectionElement> get copyWith => _$FormSectionElementCopyWithImpl<FormSectionElement>(this as FormSectionElement, _$identity);

  /// Serializes this FormSectionElement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FormSectionElement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormSectionElement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.header, _this.header) || other.header == _this.header)&&(identical(other.footer, _this.footer) || other.footer == _this.footer)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FormSectionElement;
  return Object.hash(runtimeType,_this.id,_this.header,_this.footer,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as FormSectionElement;
  return 'FormSectionElement(id: ${_this.id}, header: ${_this.header}, footer: ${_this.footer}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $FormSectionElementCopyWith<$Res>  {
  factory $FormSectionElementCopyWith(FormSectionElement value, $Res Function(FormSectionElement) _then) = _$FormSectionElementCopyWithImpl;
@useResult
$Res call({
 String id, String? header, String? footer, List<FormItemElement> items
});




}
/// @nodoc
class _$FormSectionElementCopyWithImpl<$Res>
    implements $FormSectionElementCopyWith<$Res> {
  _$FormSectionElementCopyWithImpl(this._self, this._then);

  final FormSectionElement _self;
  final $Res Function(FormSectionElement) _then;

/// Create a copy of FormSectionElement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? header = freezed,Object? footer = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,header: freezed == header ? _self.header : header // ignore: cast_nullable_to_non_nullable
as String?,footer: freezed == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<FormItemElement>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class FlowSectionElement implements FormSectionElement {
  const FlowSectionElement({required this.id, this.header, this.footer, required  List<FormItemElement> items,  String? $type}): _items = items,$type = $type ?? 'flowSection';
  factory FlowSectionElement.fromJson(Map<String, dynamic> json) => _$FlowSectionElementFromJson(json);

@override final  String id;
@override final  String? header;
@override final  String? footer;
 final  List<FormItemElement> _items;
@override List<FormItemElement> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormSectionElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlowSectionElementCopyWith<FlowSectionElement> get copyWith => _$FlowSectionElementCopyWithImpl<FlowSectionElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlowSectionElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FlowSectionElement&&(identical(other.id, id) || other.id == id)&&(identical(other.header, header) || other.header == header)&&(identical(other.footer, footer) || other.footer == footer)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,header,footer,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'FormSectionElement.flowSection(id: $id, header: $header, footer: $footer, items: $items)';
}


}

/// @nodoc
abstract mixin class $FlowSectionElementCopyWith<$Res> implements $FormSectionElementCopyWith<$Res> {
  factory $FlowSectionElementCopyWith(FlowSectionElement value, $Res Function(FlowSectionElement) _then) = _$FlowSectionElementCopyWithImpl;
@override @useResult
$Res call({
 String id, String? header, String? footer, List<FormItemElement> items
});




}
/// @nodoc
class _$FlowSectionElementCopyWithImpl<$Res>
    implements $FlowSectionElementCopyWith<$Res> {
  _$FlowSectionElementCopyWithImpl(this._self, this._then);

  final FlowSectionElement _self;
  final $Res Function(FlowSectionElement) _then;

/// Create a copy of FormSectionElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? header = freezed,Object? footer = freezed,Object? items = null,}) {
  return _then(FlowSectionElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,header: freezed == header ? _self.header : header // ignore: cast_nullable_to_non_nullable
as String?,footer: freezed == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FormItemElement>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ListSectionElement implements FormSectionElement {
  const ListSectionElement({required this.id, this.header, this.footer, required  List<FormItemElement> items, required this.allowDeletion, required this.allowAddition, required this.allowReorder, this.onReorder, this.onDeletion, this.onAddition,  String? $type}): _items = items,$type = $type ?? 'listSection';
  factory ListSectionElement.fromJson(Map<String, dynamic> json) => _$ListSectionElementFromJson(json);

@override final  String id;
@override final  String? header;
@override final  String? footer;
 final  List<FormItemElement> _items;
@override List<FormItemElement> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  bool allowDeletion;
 final  bool allowAddition;
 final  bool allowReorder;
 final  SelectorID? onReorder;
 final  SelectorID? onDeletion;
 final  SelectorID? onAddition;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of FormSectionElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListSectionElementCopyWith<ListSectionElement> get copyWith => _$ListSectionElementCopyWithImpl<ListSectionElement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListSectionElementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ListSectionElement&&(identical(other.id, id) || other.id == id)&&(identical(other.header, header) || other.header == header)&&(identical(other.footer, footer) || other.footer == footer)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.allowDeletion, allowDeletion) || other.allowDeletion == allowDeletion)&&(identical(other.allowAddition, allowAddition) || other.allowAddition == allowAddition)&&(identical(other.allowReorder, allowReorder) || other.allowReorder == allowReorder)&&(identical(other.onReorder, onReorder) || other.onReorder == onReorder)&&(identical(other.onDeletion, onDeletion) || other.onDeletion == onDeletion)&&(identical(other.onAddition, onAddition) || other.onAddition == onAddition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,header,footer,const DeepCollectionEquality().hash(_items),allowDeletion,allowAddition,allowReorder,onReorder,onDeletion,onAddition);
}

@override
String toString() {
    return 'FormSectionElement.listSection(id: $id, header: $header, footer: $footer, items: $items, allowDeletion: $allowDeletion, allowAddition: $allowAddition, allowReorder: $allowReorder, onReorder: $onReorder, onDeletion: $onDeletion, onAddition: $onAddition)';
}


}

/// @nodoc
abstract mixin class $ListSectionElementCopyWith<$Res> implements $FormSectionElementCopyWith<$Res> {
  factory $ListSectionElementCopyWith(ListSectionElement value, $Res Function(ListSectionElement) _then) = _$ListSectionElementCopyWithImpl;
@override @useResult
$Res call({
 String id, String? header, String? footer, List<FormItemElement> items, bool allowDeletion, bool allowAddition, bool allowReorder, SelectorID? onReorder, SelectorID? onDeletion, SelectorID? onAddition
});




}
/// @nodoc
class _$ListSectionElementCopyWithImpl<$Res>
    implements $ListSectionElementCopyWith<$Res> {
  _$ListSectionElementCopyWithImpl(this._self, this._then);

  final ListSectionElement _self;
  final $Res Function(ListSectionElement) _then;

/// Create a copy of FormSectionElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? header = freezed,Object? footer = freezed,Object? items = null,Object? allowDeletion = null,Object? allowAddition = null,Object? allowReorder = null,Object? onReorder = freezed,Object? onDeletion = freezed,Object? onAddition = freezed,}) {
  return _then(ListSectionElement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,header: freezed == header ? _self.header : header // ignore: cast_nullable_to_non_nullable
as String?,footer: freezed == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FormItemElement>,allowDeletion: null == allowDeletion ? _self.allowDeletion : allowDeletion // ignore: cast_nullable_to_non_nullable
as bool,allowAddition: null == allowAddition ? _self.allowAddition : allowAddition // ignore: cast_nullable_to_non_nullable
as bool,allowReorder: null == allowReorder ? _self.allowReorder : allowReorder // ignore: cast_nullable_to_non_nullable
as bool,onReorder: freezed == onReorder ? _self.onReorder : onReorder // ignore: cast_nullable_to_non_nullable
as SelectorID?,onDeletion: freezed == onDeletion ? _self.onDeletion : onDeletion // ignore: cast_nullable_to_non_nullable
as SelectorID?,onAddition: freezed == onAddition ? _self.onAddition : onAddition // ignore: cast_nullable_to_non_nullable
as SelectorID?,
  ));
}


}


/// @nodoc
mixin _$ExecuteInWebViewSource {

 String get html; String get baseUrl; bool get loadCSS; bool get loadImages; String? get userAgent;
/// Create a copy of ExecuteInWebViewSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExecuteInWebViewSourceCopyWith<ExecuteInWebViewSource> get copyWith => _$ExecuteInWebViewSourceCopyWithImpl<ExecuteInWebViewSource>(this as ExecuteInWebViewSource, _$identity);

  /// Serializes this ExecuteInWebViewSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExecuteInWebViewSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExecuteInWebViewSource&&(identical(other.html, _this.html) || other.html == _this.html)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.loadCSS, _this.loadCSS) || other.loadCSS == _this.loadCSS)&&(identical(other.loadImages, _this.loadImages) || other.loadImages == _this.loadImages)&&(identical(other.userAgent, _this.userAgent) || other.userAgent == _this.userAgent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExecuteInWebViewSource;
  return Object.hash(runtimeType,_this.html,_this.baseUrl,_this.loadCSS,_this.loadImages,_this.userAgent);
}

@override
String toString() {
  final _this = this as ExecuteInWebViewSource;
  return 'ExecuteInWebViewSource(html: ${_this.html}, baseUrl: ${_this.baseUrl}, loadCSS: ${_this.loadCSS}, loadImages: ${_this.loadImages}, userAgent: ${_this.userAgent})';
}


}

/// @nodoc
abstract mixin class $ExecuteInWebViewSourceCopyWith<$Res>  {
  factory $ExecuteInWebViewSourceCopyWith(ExecuteInWebViewSource value, $Res Function(ExecuteInWebViewSource) _then) = _$ExecuteInWebViewSourceCopyWithImpl;
@useResult
$Res call({
 String html, String baseUrl, bool loadCSS, bool loadImages, String? userAgent
});




}
/// @nodoc
class _$ExecuteInWebViewSourceCopyWithImpl<$Res>
    implements $ExecuteInWebViewSourceCopyWith<$Res> {
  _$ExecuteInWebViewSourceCopyWithImpl(this._self, this._then);

  final ExecuteInWebViewSource _self;
  final $Res Function(ExecuteInWebViewSource) _then;

/// Create a copy of ExecuteInWebViewSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? html = null,Object? baseUrl = null,Object? loadCSS = null,Object? loadImages = null,Object? userAgent = freezed,}) {
  return _then(ExecuteInWebViewSource(
html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,loadCSS: null == loadCSS ? _self.loadCSS : loadCSS // ignore: cast_nullable_to_non_nullable
as bool,loadImages: null == loadImages ? _self.loadImages : loadImages // ignore: cast_nullable_to_non_nullable
as bool,userAgent: freezed == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ExecuteInWebViewSource implements ExecuteInWebViewSource {
  const _ExecuteInWebViewSource({required this.html, required this.baseUrl, required this.loadCSS, required this.loadImages, this.userAgent});
  factory _ExecuteInWebViewSource.fromJson(Map<String, dynamic> json) => _$ExecuteInWebViewSourceFromJson(json);

@override final  String html;
@override final  String baseUrl;
@override final  bool loadCSS;
@override final  bool loadImages;
@override final  String? userAgent;

/// Create a copy of ExecuteInWebViewSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExecuteInWebViewSourceCopyWith<_ExecuteInWebViewSource> get copyWith => __$ExecuteInWebViewSourceCopyWithImpl<_ExecuteInWebViewSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExecuteInWebViewSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExecuteInWebViewSource&&(identical(other.html, html) || other.html == html)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.loadCSS, loadCSS) || other.loadCSS == loadCSS)&&(identical(other.loadImages, loadImages) || other.loadImages == loadImages)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,html,baseUrl,loadCSS,loadImages,userAgent);
}

@override
String toString() {
    return 'ExecuteInWebViewSource(html: $html, baseUrl: $baseUrl, loadCSS: $loadCSS, loadImages: $loadImages, userAgent: $userAgent)';
}


}

/// @nodoc
abstract mixin class _$ExecuteInWebViewSourceCopyWith<$Res> implements $ExecuteInWebViewSourceCopyWith<$Res> {
  factory _$ExecuteInWebViewSourceCopyWith(_ExecuteInWebViewSource value, $Res Function(_ExecuteInWebViewSource) _then) = __$ExecuteInWebViewSourceCopyWithImpl;
@override @useResult
$Res call({
 String html, String baseUrl, bool loadCSS, bool loadImages, String? userAgent
});




}
/// @nodoc
class __$ExecuteInWebViewSourceCopyWithImpl<$Res>
    implements _$ExecuteInWebViewSourceCopyWith<$Res> {
  __$ExecuteInWebViewSourceCopyWithImpl(this._self, this._then);

  final _ExecuteInWebViewSource _self;
  final $Res Function(_ExecuteInWebViewSource) _then;

/// Create a copy of ExecuteInWebViewSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? html = null,Object? baseUrl = null,Object? loadCSS = null,Object? loadImages = null,Object? userAgent = freezed,}) {
  return _then(_ExecuteInWebViewSource(
html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,loadCSS: null == loadCSS ? _self.loadCSS : loadCSS // ignore: cast_nullable_to_non_nullable
as bool,loadImages: null == loadImages ? _self.loadImages : loadImages // ignore: cast_nullable_to_non_nullable
as bool,userAgent: freezed == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PaperbackCookie {

 String get name; String get value; String get domain; String? get path; DateTime? get created; DateTime? get expires;
/// Create a copy of PaperbackCookie
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaperbackCookieCopyWith<PaperbackCookie> get copyWith => _$PaperbackCookieCopyWithImpl<PaperbackCookie>(this as PaperbackCookie, _$identity);

  /// Serializes this PaperbackCookie to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaperbackCookie;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaperbackCookie&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.domain, _this.domain) || other.domain == _this.domain)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.created, _this.created) || other.created == _this.created)&&(identical(other.expires, _this.expires) || other.expires == _this.expires));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaperbackCookie;
  return Object.hash(runtimeType,_this.name,_this.value,_this.domain,_this.path,_this.created,_this.expires);
}

@override
String toString() {
  final _this = this as PaperbackCookie;
  return 'PaperbackCookie(name: ${_this.name}, value: ${_this.value}, domain: ${_this.domain}, path: ${_this.path}, created: ${_this.created}, expires: ${_this.expires})';
}


}

/// @nodoc
abstract mixin class $PaperbackCookieCopyWith<$Res>  {
  factory $PaperbackCookieCopyWith(PaperbackCookie value, $Res Function(PaperbackCookie) _then) = _$PaperbackCookieCopyWithImpl;
@useResult
$Res call({
 String name, String value, String domain, String? path, DateTime? created, DateTime? expires
});




}
/// @nodoc
class _$PaperbackCookieCopyWithImpl<$Res>
    implements $PaperbackCookieCopyWith<$Res> {
  _$PaperbackCookieCopyWithImpl(this._self, this._then);

  final PaperbackCookie _self;
  final $Res Function(PaperbackCookie) _then;

/// Create a copy of PaperbackCookie
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,Object? domain = null,Object? path = freezed,Object? created = freezed,Object? expires = freezed,}) {
  return _then(PaperbackCookie(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime?,expires: freezed == expires ? _self.expires : expires // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PaperbackCookie implements PaperbackCookie {
  const _PaperbackCookie({required this.name, required this.value, required this.domain, this.path, this.created, this.expires});
  factory _PaperbackCookie.fromJson(Map<String, dynamic> json) => _$PaperbackCookieFromJson(json);

@override final  String name;
@override final  String value;
@override final  String domain;
@override final  String? path;
@override final  DateTime? created;
@override final  DateTime? expires;

/// Create a copy of PaperbackCookie
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaperbackCookieCopyWith<_PaperbackCookie> get copyWith => __$PaperbackCookieCopyWithImpl<_PaperbackCookie>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaperbackCookieToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaperbackCookie&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value)&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.path, path) || other.path == path)&&(identical(other.created, created) || other.created == created)&&(identical(other.expires, expires) || other.expires == expires));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,value,domain,path,created,expires);
}

@override
String toString() {
    return 'PaperbackCookie(name: $name, value: $value, domain: $domain, path: $path, created: $created, expires: $expires)';
}


}

/// @nodoc
abstract mixin class _$PaperbackCookieCopyWith<$Res> implements $PaperbackCookieCopyWith<$Res> {
  factory _$PaperbackCookieCopyWith(_PaperbackCookie value, $Res Function(_PaperbackCookie) _then) = __$PaperbackCookieCopyWithImpl;
@override @useResult
$Res call({
 String name, String value, String domain, String? path, DateTime? created, DateTime? expires
});




}
/// @nodoc
class __$PaperbackCookieCopyWithImpl<$Res>
    implements _$PaperbackCookieCopyWith<$Res> {
  __$PaperbackCookieCopyWithImpl(this._self, this._then);

  final _PaperbackCookie _self;
  final $Res Function(_PaperbackCookie) _then;

/// Create a copy of PaperbackCookie
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,Object? domain = null,Object? path = freezed,Object? created = freezed,Object? expires = freezed,}) {
  return _then(_PaperbackCookie(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime?,expires: freezed == expires ? _self.expires : expires // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WebViewStorage {

 List<PaperbackCookie> get cookies;
/// Create a copy of WebViewStorage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebViewStorageCopyWith<WebViewStorage> get copyWith => _$WebViewStorageCopyWithImpl<WebViewStorage>(this as WebViewStorage, _$identity);

  /// Serializes this WebViewStorage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WebViewStorage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebViewStorage&&const DeepCollectionEquality().equals(other.cookies, _this.cookies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WebViewStorage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.cookies));
}

@override
String toString() {
  final _this = this as WebViewStorage;
  return 'WebViewStorage(cookies: ${_this.cookies})';
}


}

/// @nodoc
abstract mixin class $WebViewStorageCopyWith<$Res>  {
  factory $WebViewStorageCopyWith(WebViewStorage value, $Res Function(WebViewStorage) _then) = _$WebViewStorageCopyWithImpl;
@useResult
$Res call({
 List<PaperbackCookie> cookies
});




}
/// @nodoc
class _$WebViewStorageCopyWithImpl<$Res>
    implements $WebViewStorageCopyWith<$Res> {
  _$WebViewStorageCopyWithImpl(this._self, this._then);

  final WebViewStorage _self;
  final $Res Function(WebViewStorage) _then;

/// Create a copy of WebViewStorage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cookies = null,}) {
  return _then(WebViewStorage(
cookies: null == cookies ? _self.cookies : cookies // ignore: cast_nullable_to_non_nullable
as List<PaperbackCookie>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _WebViewStorage implements WebViewStorage {
  const _WebViewStorage({ List<PaperbackCookie> cookies = const []}): _cookies = cookies;
  factory _WebViewStorage.fromJson(Map<String, dynamic> json) => _$WebViewStorageFromJson(json);

 final  List<PaperbackCookie> _cookies;
@override@JsonKey() List<PaperbackCookie> get cookies {
  if (_cookies is EqualUnmodifiableListView) return _cookies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cookies);
}


/// Create a copy of WebViewStorage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebViewStorageCopyWith<_WebViewStorage> get copyWith => __$WebViewStorageCopyWithImpl<_WebViewStorage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebViewStorageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebViewStorage&&const DeepCollectionEquality().equals(other.cookies, _cookies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_cookies));
}

@override
String toString() {
    return 'WebViewStorage(cookies: $cookies)';
}


}

/// @nodoc
abstract mixin class _$WebViewStorageCopyWith<$Res> implements $WebViewStorageCopyWith<$Res> {
  factory _$WebViewStorageCopyWith(_WebViewStorage value, $Res Function(_WebViewStorage) _then) = __$WebViewStorageCopyWithImpl;
@override @useResult
$Res call({
 List<PaperbackCookie> cookies
});




}
/// @nodoc
class __$WebViewStorageCopyWithImpl<$Res>
    implements _$WebViewStorageCopyWith<$Res> {
  __$WebViewStorageCopyWithImpl(this._self, this._then);

  final _WebViewStorage _self;
  final $Res Function(_WebViewStorage) _then;

/// Create a copy of WebViewStorage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cookies = null,}) {
  return _then(_WebViewStorage(
cookies: null == cookies ? _self._cookies : cookies // ignore: cast_nullable_to_non_nullable
as List<PaperbackCookie>,
  ));
}


}


/// @nodoc
mixin _$ExecuteInWebViewContext {

 ExecuteInWebViewSource get source; String get inject; WebViewStorage get storage;
/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExecuteInWebViewContextCopyWith<ExecuteInWebViewContext> get copyWith => _$ExecuteInWebViewContextCopyWithImpl<ExecuteInWebViewContext>(this as ExecuteInWebViewContext, _$identity);

  /// Serializes this ExecuteInWebViewContext to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExecuteInWebViewContext;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExecuteInWebViewContext&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.inject, _this.inject) || other.inject == _this.inject)&&(identical(other.storage, _this.storage) || other.storage == _this.storage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExecuteInWebViewContext;
  return Object.hash(runtimeType,_this.source,_this.inject,_this.storage);
}

@override
String toString() {
  final _this = this as ExecuteInWebViewContext;
  return 'ExecuteInWebViewContext(source: ${_this.source}, inject: ${_this.inject}, storage: ${_this.storage})';
}


}

/// @nodoc
abstract mixin class $ExecuteInWebViewContextCopyWith<$Res>  {
  factory $ExecuteInWebViewContextCopyWith(ExecuteInWebViewContext value, $Res Function(ExecuteInWebViewContext) _then) = _$ExecuteInWebViewContextCopyWithImpl;
@useResult
$Res call({
 ExecuteInWebViewSource source, String inject, WebViewStorage storage
});


$ExecuteInWebViewSourceCopyWith<$Res> get source;$WebViewStorageCopyWith<$Res> get storage;

}
/// @nodoc
class _$ExecuteInWebViewContextCopyWithImpl<$Res>
    implements $ExecuteInWebViewContextCopyWith<$Res> {
  _$ExecuteInWebViewContextCopyWithImpl(this._self, this._then);

  final ExecuteInWebViewContext _self;
  final $Res Function(ExecuteInWebViewContext) _then;

/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? inject = null,Object? storage = null,}) {
  return _then(ExecuteInWebViewContext(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ExecuteInWebViewSource,inject: null == inject ? _self.inject : inject // ignore: cast_nullable_to_non_nullable
as String,storage: null == storage ? _self.storage : storage // ignore: cast_nullable_to_non_nullable
as WebViewStorage,
  ));
}
/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExecuteInWebViewSourceCopyWith<$Res> get source {
  
  return $ExecuteInWebViewSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebViewStorageCopyWith<$Res> get storage {
  
  return $WebViewStorageCopyWith<$Res>(_self.storage, (value) {
    return _then(_self.copyWith(storage: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _ExecuteInWebViewContext implements ExecuteInWebViewContext {
  const _ExecuteInWebViewContext({required this.source, required this.inject, this.storage = const WebViewStorage()});
  factory _ExecuteInWebViewContext.fromJson(Map<String, dynamic> json) => _$ExecuteInWebViewContextFromJson(json);

@override final  ExecuteInWebViewSource source;
@override final  String inject;
@override@JsonKey() final  WebViewStorage storage;

/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExecuteInWebViewContextCopyWith<_ExecuteInWebViewContext> get copyWith => __$ExecuteInWebViewContextCopyWithImpl<_ExecuteInWebViewContext>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExecuteInWebViewContextToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExecuteInWebViewContext&&(identical(other.source, source) || other.source == source)&&(identical(other.inject, inject) || other.inject == inject)&&(identical(other.storage, storage) || other.storage == storage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,inject,storage);
}

@override
String toString() {
    return 'ExecuteInWebViewContext(source: $source, inject: $inject, storage: $storage)';
}


}

/// @nodoc
abstract mixin class _$ExecuteInWebViewContextCopyWith<$Res> implements $ExecuteInWebViewContextCopyWith<$Res> {
  factory _$ExecuteInWebViewContextCopyWith(_ExecuteInWebViewContext value, $Res Function(_ExecuteInWebViewContext) _then) = __$ExecuteInWebViewContextCopyWithImpl;
@override @useResult
$Res call({
 ExecuteInWebViewSource source, String inject, WebViewStorage storage
});


@override $ExecuteInWebViewSourceCopyWith<$Res> get source;@override $WebViewStorageCopyWith<$Res> get storage;

}
/// @nodoc
class __$ExecuteInWebViewContextCopyWithImpl<$Res>
    implements _$ExecuteInWebViewContextCopyWith<$Res> {
  __$ExecuteInWebViewContextCopyWithImpl(this._self, this._then);

  final _ExecuteInWebViewContext _self;
  final $Res Function(_ExecuteInWebViewContext) _then;

/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? inject = null,Object? storage = null,}) {
  return _then(_ExecuteInWebViewContext(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ExecuteInWebViewSource,inject: null == inject ? _self.inject : inject // ignore: cast_nullable_to_non_nullable
as String,storage: null == storage ? _self.storage : storage // ignore: cast_nullable_to_non_nullable
as WebViewStorage,
  ));
}

/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExecuteInWebViewSourceCopyWith<$Res> get source {
  
  return $ExecuteInWebViewSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}/// Create a copy of ExecuteInWebViewContext
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebViewStorageCopyWith<$Res> get storage {
  
  return $WebViewStorageCopyWith<$Res>(_self.storage, (value) {
    return _then(_self.copyWith(storage: value));
  });
}
}


/// @nodoc
mixin _$WebViewExecutionResult {

 dynamic get result; WebViewStorage get storage;
/// Create a copy of WebViewExecutionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebViewExecutionResultCopyWith<WebViewExecutionResult> get copyWith => _$WebViewExecutionResultCopyWithImpl<WebViewExecutionResult>(this as WebViewExecutionResult, _$identity);

  /// Serializes this WebViewExecutionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WebViewExecutionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebViewExecutionResult&&const DeepCollectionEquality().equals(other.result, _this.result)&&(identical(other.storage, _this.storage) || other.storage == _this.storage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WebViewExecutionResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.result),_this.storage);
}

@override
String toString() {
  final _this = this as WebViewExecutionResult;
  return 'WebViewExecutionResult(result: ${_this.result}, storage: ${_this.storage})';
}


}

/// @nodoc
abstract mixin class $WebViewExecutionResultCopyWith<$Res>  {
  factory $WebViewExecutionResultCopyWith(WebViewExecutionResult value, $Res Function(WebViewExecutionResult) _then) = _$WebViewExecutionResultCopyWithImpl;
@useResult
$Res call({
 dynamic result, WebViewStorage storage
});


$WebViewStorageCopyWith<$Res> get storage;

}
/// @nodoc
class _$WebViewExecutionResultCopyWithImpl<$Res>
    implements $WebViewExecutionResultCopyWith<$Res> {
  _$WebViewExecutionResultCopyWithImpl(this._self, this._then);

  final WebViewExecutionResult _self;
  final $Res Function(WebViewExecutionResult) _then;

/// Create a copy of WebViewExecutionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? storage = null,}) {
  return _then(WebViewExecutionResult(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as dynamic,storage: null == storage ? _self.storage : storage // ignore: cast_nullable_to_non_nullable
as WebViewStorage,
  ));
}
/// Create a copy of WebViewExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebViewStorageCopyWith<$Res> get storage {
  
  return $WebViewStorageCopyWith<$Res>(_self.storage, (value) {
    return _then(_self.copyWith(storage: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _WebViewExecutionResult implements WebViewExecutionResult {
  const _WebViewExecutionResult({required this.result, this.storage = const WebViewStorage()});
  factory _WebViewExecutionResult.fromJson(Map<String, dynamic> json) => _$WebViewExecutionResultFromJson(json);

@override final  dynamic result;
@override@JsonKey() final  WebViewStorage storage;

/// Create a copy of WebViewExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebViewExecutionResultCopyWith<_WebViewExecutionResult> get copyWith => __$WebViewExecutionResultCopyWithImpl<_WebViewExecutionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebViewExecutionResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebViewExecutionResult&&const DeepCollectionEquality().equals(other.result, result)&&(identical(other.storage, storage) || other.storage == storage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(result),storage);
}

@override
String toString() {
    return 'WebViewExecutionResult(result: $result, storage: $storage)';
}


}

/// @nodoc
abstract mixin class _$WebViewExecutionResultCopyWith<$Res> implements $WebViewExecutionResultCopyWith<$Res> {
  factory _$WebViewExecutionResultCopyWith(_WebViewExecutionResult value, $Res Function(_WebViewExecutionResult) _then) = __$WebViewExecutionResultCopyWithImpl;
@override @useResult
$Res call({
 dynamic result, WebViewStorage storage
});


@override $WebViewStorageCopyWith<$Res> get storage;

}
/// @nodoc
class __$WebViewExecutionResultCopyWithImpl<$Res>
    implements _$WebViewExecutionResultCopyWith<$Res> {
  __$WebViewExecutionResultCopyWithImpl(this._self, this._then);

  final _WebViewExecutionResult _self;
  final $Res Function(_WebViewExecutionResult) _then;

/// Create a copy of WebViewExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? storage = null,}) {
  return _then(_WebViewExecutionResult(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as dynamic,storage: null == storage ? _self.storage : storage // ignore: cast_nullable_to_non_nullable
as WebViewStorage,
  ));
}

/// Create a copy of WebViewExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebViewStorageCopyWith<$Res> get storage {
  
  return $WebViewStorageCopyWith<$Res>(_self.storage, (value) {
    return _then(_self.copyWith(storage: value));
  });
}
}

// dart format on
