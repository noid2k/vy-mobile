// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_page_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomePageData {

 int get id; String get slug; String get status; int get version; Map<String, dynamic>? get hero; Map<String, dynamic>? get about; String? get bottomImage; List<PageSection> get sections; String? get updatedAt;
/// Create a copy of HomePageData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomePageDataCopyWith<HomePageData> get copyWith => _$HomePageDataCopyWithImpl<HomePageData>(this as HomePageData, _$identity);

  /// Serializes this HomePageData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomePageData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePageData&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.hero, _this.hero)&&const DeepCollectionEquality().equals(other.about, _this.about)&&(identical(other.bottomImage, _this.bottomImage) || other.bottomImage == _this.bottomImage)&&const DeepCollectionEquality().equals(other.sections, _this.sections)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomePageData;
  return Object.hash(runtimeType,_this.id,_this.slug,_this.status,_this.version,const DeepCollectionEquality().hash(_this.hero),const DeepCollectionEquality().hash(_this.about),_this.bottomImage,const DeepCollectionEquality().hash(_this.sections),_this.updatedAt);
}

@override
String toString() {
  final _this = this as HomePageData;
  return 'HomePageData(id: ${_this.id}, slug: ${_this.slug}, status: ${_this.status}, version: ${_this.version}, hero: ${_this.hero}, about: ${_this.about}, bottomImage: ${_this.bottomImage}, sections: ${_this.sections}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $HomePageDataCopyWith<$Res>  {
  factory $HomePageDataCopyWith(HomePageData value, $Res Function(HomePageData) _then) = _$HomePageDataCopyWithImpl;
@useResult
$Res call({
 int id, String slug, String status, int version, Map<String, dynamic>? hero, Map<String, dynamic>? about, String? bottomImage, List<PageSection> sections, String? updatedAt
});




}
/// @nodoc
class _$HomePageDataCopyWithImpl<$Res>
    implements $HomePageDataCopyWith<$Res> {
  _$HomePageDataCopyWithImpl(this._self, this._then);

  final HomePageData _self;
  final $Res Function(HomePageData) _then;

/// Create a copy of HomePageData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? status = null,Object? version = null,Object? hero = freezed,Object? about = freezed,Object? bottomImage = freezed,Object? sections = null,Object? updatedAt = freezed,}) {
  return _then(HomePageData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,hero: freezed == hero ? _self.hero : hero // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,bottomImage: freezed == bottomImage ? _self.bottomImage : bottomImage // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<PageSection>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomePageData].
extension HomePageDataPatterns on HomePageData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomePageData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomePageData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomePageData value)  $default,){
final _that = this;
switch (_that) {
case _HomePageData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomePageData value)?  $default,){
final _that = this;
switch (_that) {
case _HomePageData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String slug,  String status,  int version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about,  String? bottomImage,  List<PageSection> sections,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomePageData() when $default != null:
return $default(_that.id,_that.slug,_that.status,_that.version,_that.hero,_that.about,_that.bottomImage,_that.sections,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String slug,  String status,  int version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about,  String? bottomImage,  List<PageSection> sections,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _HomePageData():
return $default(_that.id,_that.slug,_that.status,_that.version,_that.hero,_that.about,_that.bottomImage,_that.sections,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String slug,  String status,  int version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about,  String? bottomImage,  List<PageSection> sections,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _HomePageData() when $default != null:
return $default(_that.id,_that.slug,_that.status,_that.version,_that.hero,_that.about,_that.bottomImage,_that.sections,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomePageData implements HomePageData {
  const _HomePageData({required this.id, required this.slug, required this.status, required this.version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about, this.bottomImage,  List<PageSection> sections = const [], this.updatedAt}): _hero = hero,_about = about,_sections = sections;
  factory _HomePageData.fromJson(Map<String, dynamic> json) => _$HomePageDataFromJson(json);

@override final  int id;
@override final  String slug;
@override final  String status;
@override final  int version;
 final  Map<String, dynamic>? _hero;
@override Map<String, dynamic>? get hero {
  final value = _hero;
  if (value == null) return null;
  if (_hero is EqualUnmodifiableMapView) return _hero;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _about;
@override Map<String, dynamic>? get about {
  final value = _about;
  if (value == null) return null;
  if (_about is EqualUnmodifiableMapView) return _about;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? bottomImage;
 final  List<PageSection> _sections;
@override@JsonKey() List<PageSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

@override final  String? updatedAt;

/// Create a copy of HomePageData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomePageDataCopyWith<_HomePageData> get copyWith => __$HomePageDataCopyWithImpl<_HomePageData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomePageDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomePageData&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.hero, _hero)&&const DeepCollectionEquality().equals(other.about, _about)&&(identical(other.bottomImage, bottomImage) || other.bottomImage == bottomImage)&&const DeepCollectionEquality().equals(other.sections, _sections)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,slug,status,version,const DeepCollectionEquality().hash(_hero),const DeepCollectionEquality().hash(_about),bottomImage,const DeepCollectionEquality().hash(_sections),updatedAt);
}

@override
String toString() {
    return 'HomePageData(id: $id, slug: $slug, status: $status, version: $version, hero: $hero, about: $about, bottomImage: $bottomImage, sections: $sections, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$HomePageDataCopyWith<$Res> implements $HomePageDataCopyWith<$Res> {
  factory _$HomePageDataCopyWith(_HomePageData value, $Res Function(_HomePageData) _then) = __$HomePageDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String slug, String status, int version, Map<String, dynamic>? hero, Map<String, dynamic>? about, String? bottomImage, List<PageSection> sections, String? updatedAt
});




}
/// @nodoc
class __$HomePageDataCopyWithImpl<$Res>
    implements _$HomePageDataCopyWith<$Res> {
  __$HomePageDataCopyWithImpl(this._self, this._then);

  final _HomePageData _self;
  final $Res Function(_HomePageData) _then;

/// Create a copy of HomePageData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? status = null,Object? version = null,Object? hero = freezed,Object? about = freezed,Object? bottomImage = freezed,Object? sections = null,Object? updatedAt = freezed,}) {
  return _then(_HomePageData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,hero: freezed == hero ? _self._hero : hero // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,about: freezed == about ? _self._about : about // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,bottomImage: freezed == bottomImage ? _self.bottomImage : bottomImage // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<PageSection>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
