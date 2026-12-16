// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'designer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Designer {

 int get id; String get name; String? get bio; String? get videoUrl;@JsonKey(name: 'origin_country') String? get originCountry;@JsonKey(name: 'origin_year') String? get originYear; String? get type; String? get leadDesigner; String? get products; String? get team; String? get stores; List<FileModel> get files; String? get createdAt;
/// Create a copy of Designer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesignerCopyWith<Designer> get copyWith => _$DesignerCopyWithImpl<Designer>(this as Designer, _$identity);

  /// Serializes this Designer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Designer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Designer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.videoUrl, _this.videoUrl) || other.videoUrl == _this.videoUrl)&&(identical(other.originCountry, _this.originCountry) || other.originCountry == _this.originCountry)&&(identical(other.originYear, _this.originYear) || other.originYear == _this.originYear)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.leadDesigner, _this.leadDesigner) || other.leadDesigner == _this.leadDesigner)&&(identical(other.products, _this.products) || other.products == _this.products)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.stores, _this.stores) || other.stores == _this.stores)&&const DeepCollectionEquality().equals(other.files, _this.files)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Designer;
  return Object.hash(runtimeType,_this.id,_this.name,_this.bio,_this.videoUrl,_this.originCountry,_this.originYear,_this.type,_this.leadDesigner,_this.products,_this.team,_this.stores,const DeepCollectionEquality().hash(_this.files),_this.createdAt);
}

@override
String toString() {
  final _this = this as Designer;
  return 'Designer(id: ${_this.id}, name: ${_this.name}, bio: ${_this.bio}, videoUrl: ${_this.videoUrl}, originCountry: ${_this.originCountry}, originYear: ${_this.originYear}, type: ${_this.type}, leadDesigner: ${_this.leadDesigner}, products: ${_this.products}, team: ${_this.team}, stores: ${_this.stores}, files: ${_this.files}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $DesignerCopyWith<$Res>  {
  factory $DesignerCopyWith(Designer value, $Res Function(Designer) _then) = _$DesignerCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? bio, String? videoUrl,@JsonKey(name: 'origin_country') String? originCountry,@JsonKey(name: 'origin_year') String? originYear, String? type, String? leadDesigner, String? products, String? team, String? stores, List<FileModel> files, String? createdAt
});




}
/// @nodoc
class _$DesignerCopyWithImpl<$Res>
    implements $DesignerCopyWith<$Res> {
  _$DesignerCopyWithImpl(this._self, this._then);

  final Designer _self;
  final $Res Function(Designer) _then;

/// Create a copy of Designer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? bio = freezed,Object? videoUrl = freezed,Object? originCountry = freezed,Object? originYear = freezed,Object? type = freezed,Object? leadDesigner = freezed,Object? products = freezed,Object? team = freezed,Object? stores = freezed,Object? files = null,Object? createdAt = freezed,}) {
  return _then(Designer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,originCountry: freezed == originCountry ? _self.originCountry : originCountry // ignore: cast_nullable_to_non_nullable
as String?,originYear: freezed == originYear ? _self.originYear : originYear // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,leadDesigner: freezed == leadDesigner ? _self.leadDesigner : leadDesigner // ignore: cast_nullable_to_non_nullable
as String?,products: freezed == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as String?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String?,stores: freezed == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<FileModel>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Designer].
extension DesignerPatterns on Designer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Designer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Designer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Designer value)  $default,){
final _that = this;
switch (_that) {
case _Designer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Designer value)?  $default,){
final _that = this;
switch (_that) {
case _Designer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? bio,  String? videoUrl, @JsonKey(name: 'origin_country')  String? originCountry, @JsonKey(name: 'origin_year')  String? originYear,  String? type,  String? leadDesigner,  String? products,  String? team,  String? stores,  List<FileModel> files,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Designer() when $default != null:
return $default(_that.id,_that.name,_that.bio,_that.videoUrl,_that.originCountry,_that.originYear,_that.type,_that.leadDesigner,_that.products,_that.team,_that.stores,_that.files,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? bio,  String? videoUrl, @JsonKey(name: 'origin_country')  String? originCountry, @JsonKey(name: 'origin_year')  String? originYear,  String? type,  String? leadDesigner,  String? products,  String? team,  String? stores,  List<FileModel> files,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Designer():
return $default(_that.id,_that.name,_that.bio,_that.videoUrl,_that.originCountry,_that.originYear,_that.type,_that.leadDesigner,_that.products,_that.team,_that.stores,_that.files,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? bio,  String? videoUrl, @JsonKey(name: 'origin_country')  String? originCountry, @JsonKey(name: 'origin_year')  String? originYear,  String? type,  String? leadDesigner,  String? products,  String? team,  String? stores,  List<FileModel> files,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Designer() when $default != null:
return $default(_that.id,_that.name,_that.bio,_that.videoUrl,_that.originCountry,_that.originYear,_that.type,_that.leadDesigner,_that.products,_that.team,_that.stores,_that.files,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Designer implements Designer {
  const _Designer({required this.id, required this.name, this.bio, this.videoUrl, @JsonKey(name: 'origin_country') this.originCountry, @JsonKey(name: 'origin_year') this.originYear, this.type, this.leadDesigner, this.products, this.team, this.stores,  List<FileModel> files = const [], this.createdAt}): _files = files;
  factory _Designer.fromJson(Map<String, dynamic> json) => _$DesignerFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? bio;
@override final  String? videoUrl;
@override@JsonKey(name: 'origin_country') final  String? originCountry;
@override@JsonKey(name: 'origin_year') final  String? originYear;
@override final  String? type;
@override final  String? leadDesigner;
@override final  String? products;
@override final  String? team;
@override final  String? stores;
 final  List<FileModel> _files;
@override@JsonKey() List<FileModel> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

@override final  String? createdAt;

/// Create a copy of Designer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DesignerCopyWith<_Designer> get copyWith => __$DesignerCopyWithImpl<_Designer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DesignerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Designer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.originCountry, originCountry) || other.originCountry == originCountry)&&(identical(other.originYear, originYear) || other.originYear == originYear)&&(identical(other.type, type) || other.type == type)&&(identical(other.leadDesigner, leadDesigner) || other.leadDesigner == leadDesigner)&&(identical(other.products, products) || other.products == products)&&(identical(other.team, team) || other.team == team)&&(identical(other.stores, stores) || other.stores == stores)&&const DeepCollectionEquality().equals(other.files, _files)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,bio,videoUrl,originCountry,originYear,type,leadDesigner,products,team,stores,const DeepCollectionEquality().hash(_files),createdAt);
}

@override
String toString() {
    return 'Designer(id: $id, name: $name, bio: $bio, videoUrl: $videoUrl, originCountry: $originCountry, originYear: $originYear, type: $type, leadDesigner: $leadDesigner, products: $products, team: $team, stores: $stores, files: $files, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DesignerCopyWith<$Res> implements $DesignerCopyWith<$Res> {
  factory _$DesignerCopyWith(_Designer value, $Res Function(_Designer) _then) = __$DesignerCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? bio, String? videoUrl,@JsonKey(name: 'origin_country') String? originCountry,@JsonKey(name: 'origin_year') String? originYear, String? type, String? leadDesigner, String? products, String? team, String? stores, List<FileModel> files, String? createdAt
});




}
/// @nodoc
class __$DesignerCopyWithImpl<$Res>
    implements _$DesignerCopyWith<$Res> {
  __$DesignerCopyWithImpl(this._self, this._then);

  final _Designer _self;
  final $Res Function(_Designer) _then;

/// Create a copy of Designer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? bio = freezed,Object? videoUrl = freezed,Object? originCountry = freezed,Object? originYear = freezed,Object? type = freezed,Object? leadDesigner = freezed,Object? products = freezed,Object? team = freezed,Object? stores = freezed,Object? files = null,Object? createdAt = freezed,}) {
  return _then(_Designer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,originCountry: freezed == originCountry ? _self.originCountry : originCountry // ignore: cast_nullable_to_non_nullable
as String?,originYear: freezed == originYear ? _self.originYear : originYear // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,leadDesigner: freezed == leadDesigner ? _self.leadDesigner : leadDesigner // ignore: cast_nullable_to_non_nullable
as String?,products: freezed == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as String?,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String?,stores: freezed == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<FileModel>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
