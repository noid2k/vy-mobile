// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_page_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomePageModel {

 int get id; String get slug; String get status; int get version; Map<String, dynamic>? get hero; Map<String, dynamic>? get about; String? get bottomImage; List<PageSectionModel> get sections; String? get updatedAt;
/// Create a copy of HomePageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomePageModelCopyWith<HomePageModel> get copyWith => _$HomePageModelCopyWithImpl<HomePageModel>(this as HomePageModel, _$identity);

  /// Serializes this HomePageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomePageModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePageModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.hero, _this.hero)&&const DeepCollectionEquality().equals(other.about, _this.about)&&(identical(other.bottomImage, _this.bottomImage) || other.bottomImage == _this.bottomImage)&&const DeepCollectionEquality().equals(other.sections, _this.sections)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomePageModel;
  return Object.hash(runtimeType,_this.id,_this.slug,_this.status,_this.version,const DeepCollectionEquality().hash(_this.hero),const DeepCollectionEquality().hash(_this.about),_this.bottomImage,const DeepCollectionEquality().hash(_this.sections),_this.updatedAt);
}

@override
String toString() {
  final _this = this as HomePageModel;
  return 'HomePageModel(id: ${_this.id}, slug: ${_this.slug}, status: ${_this.status}, version: ${_this.version}, hero: ${_this.hero}, about: ${_this.about}, bottomImage: ${_this.bottomImage}, sections: ${_this.sections}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $HomePageModelCopyWith<$Res>  {
  factory $HomePageModelCopyWith(HomePageModel value, $Res Function(HomePageModel) _then) = _$HomePageModelCopyWithImpl;
@useResult
$Res call({
 int id, String slug, String status, int version, Map<String, dynamic>? hero, Map<String, dynamic>? about, String? bottomImage, List<PageSectionModel> sections, String? updatedAt
});




}
/// @nodoc
class _$HomePageModelCopyWithImpl<$Res>
    implements $HomePageModelCopyWith<$Res> {
  _$HomePageModelCopyWithImpl(this._self, this._then);

  final HomePageModel _self;
  final $Res Function(HomePageModel) _then;

/// Create a copy of HomePageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? status = null,Object? version = null,Object? hero = freezed,Object? about = freezed,Object? bottomImage = freezed,Object? sections = null,Object? updatedAt = freezed,}) {
  return _then(HomePageModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,hero: freezed == hero ? _self.hero : hero // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,bottomImage: freezed == bottomImage ? _self.bottomImage : bottomImage // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<PageSectionModel>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomePageModel].
extension HomePageModelPatterns on HomePageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomePageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomePageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomePageModel value)  $default,){
final _that = this;
switch (_that) {
case _HomePageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomePageModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomePageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String slug,  String status,  int version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about,  String? bottomImage,  List<PageSectionModel> sections,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomePageModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String slug,  String status,  int version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about,  String? bottomImage,  List<PageSectionModel> sections,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _HomePageModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String slug,  String status,  int version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about,  String? bottomImage,  List<PageSectionModel> sections,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _HomePageModel() when $default != null:
return $default(_that.id,_that.slug,_that.status,_that.version,_that.hero,_that.about,_that.bottomImage,_that.sections,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomePageModel extends HomePageModel {
  const _HomePageModel({required this.id, required this.slug, required this.status, required this.version,  Map<String, dynamic>? hero,  Map<String, dynamic>? about, this.bottomImage,  List<PageSectionModel> sections = const [], this.updatedAt}): _hero = hero,_about = about,_sections = sections,super._();
  factory _HomePageModel.fromJson(Map<String, dynamic> json) => _$HomePageModelFromJson(json);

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
 final  List<PageSectionModel> _sections;
@override@JsonKey() List<PageSectionModel> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

@override final  String? updatedAt;

/// Create a copy of HomePageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomePageModelCopyWith<_HomePageModel> get copyWith => __$HomePageModelCopyWithImpl<_HomePageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomePageModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomePageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.status, status) || other.status == status)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.hero, _hero)&&const DeepCollectionEquality().equals(other.about, _about)&&(identical(other.bottomImage, bottomImage) || other.bottomImage == bottomImage)&&const DeepCollectionEquality().equals(other.sections, _sections)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,slug,status,version,const DeepCollectionEquality().hash(_hero),const DeepCollectionEquality().hash(_about),bottomImage,const DeepCollectionEquality().hash(_sections),updatedAt);
}

@override
String toString() {
    return 'HomePageModel(id: $id, slug: $slug, status: $status, version: $version, hero: $hero, about: $about, bottomImage: $bottomImage, sections: $sections, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$HomePageModelCopyWith<$Res> implements $HomePageModelCopyWith<$Res> {
  factory _$HomePageModelCopyWith(_HomePageModel value, $Res Function(_HomePageModel) _then) = __$HomePageModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String slug, String status, int version, Map<String, dynamic>? hero, Map<String, dynamic>? about, String? bottomImage, List<PageSectionModel> sections, String? updatedAt
});




}
/// @nodoc
class __$HomePageModelCopyWithImpl<$Res>
    implements _$HomePageModelCopyWith<$Res> {
  __$HomePageModelCopyWithImpl(this._self, this._then);

  final _HomePageModel _self;
  final $Res Function(_HomePageModel) _then;

/// Create a copy of HomePageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? status = null,Object? version = null,Object? hero = freezed,Object? about = freezed,Object? bottomImage = freezed,Object? sections = null,Object? updatedAt = freezed,}) {
  return _then(_HomePageModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,hero: freezed == hero ? _self._hero : hero // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,about: freezed == about ? _self._about : about // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,bottomImage: freezed == bottomImage ? _self.bottomImage : bottomImage // ignore: cast_nullable_to_non_nullable
as String?,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<PageSectionModel>,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PageSectionModel {

 int get id; String get type; int get order; bool get isEnabled; Map<String, dynamic> get data;
/// Create a copy of PageSectionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageSectionModelCopyWith<PageSectionModel> get copyWith => _$PageSectionModelCopyWithImpl<PageSectionModel>(this as PageSectionModel, _$identity);

  /// Serializes this PageSectionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PageSectionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageSectionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PageSectionModel;
  return Object.hash(runtimeType,_this.id,_this.type,_this.order,_this.isEnabled,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as PageSectionModel;
  return 'PageSectionModel(id: ${_this.id}, type: ${_this.type}, order: ${_this.order}, isEnabled: ${_this.isEnabled}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $PageSectionModelCopyWith<$Res>  {
  factory $PageSectionModelCopyWith(PageSectionModel value, $Res Function(PageSectionModel) _then) = _$PageSectionModelCopyWithImpl;
@useResult
$Res call({
 int id, String type, int order, bool isEnabled, Map<String, dynamic> data
});




}
/// @nodoc
class _$PageSectionModelCopyWithImpl<$Res>
    implements $PageSectionModelCopyWith<$Res> {
  _$PageSectionModelCopyWithImpl(this._self, this._then);

  final PageSectionModel _self;
  final $Res Function(PageSectionModel) _then;

/// Create a copy of PageSectionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? order = null,Object? isEnabled = null,Object? data = null,}) {
  return _then(PageSectionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [PageSectionModel].
extension PageSectionModelPatterns on PageSectionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageSectionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageSectionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageSectionModel value)  $default,){
final _that = this;
switch (_that) {
case _PageSectionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageSectionModel value)?  $default,){
final _that = this;
switch (_that) {
case _PageSectionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String type,  int order,  bool isEnabled,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageSectionModel() when $default != null:
return $default(_that.id,_that.type,_that.order,_that.isEnabled,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String type,  int order,  bool isEnabled,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _PageSectionModel():
return $default(_that.id,_that.type,_that.order,_that.isEnabled,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String type,  int order,  bool isEnabled,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _PageSectionModel() when $default != null:
return $default(_that.id,_that.type,_that.order,_that.isEnabled,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PageSectionModel extends PageSectionModel {
  const _PageSectionModel({required this.id, required this.type, required this.order, required this.isEnabled,  Map<String, dynamic> data = const {}}): _data = data,super._();
  factory _PageSectionModel.fromJson(Map<String, dynamic> json) => _$PageSectionModelFromJson(json);

@override final  int id;
@override final  String type;
@override final  int order;
@override final  bool isEnabled;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of PageSectionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageSectionModelCopyWith<_PageSectionModel> get copyWith => __$PageSectionModelCopyWithImpl<_PageSectionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PageSectionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageSectionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.order, order) || other.order == order)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,order,isEnabled,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'PageSectionModel(id: $id, type: $type, order: $order, isEnabled: $isEnabled, data: $data)';
}


}

/// @nodoc
abstract mixin class _$PageSectionModelCopyWith<$Res> implements $PageSectionModelCopyWith<$Res> {
  factory _$PageSectionModelCopyWith(_PageSectionModel value, $Res Function(_PageSectionModel) _then) = __$PageSectionModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String type, int order, bool isEnabled, Map<String, dynamic> data
});




}
/// @nodoc
class __$PageSectionModelCopyWithImpl<$Res>
    implements _$PageSectionModelCopyWith<$Res> {
  __$PageSectionModelCopyWithImpl(this._self, this._then);

  final _PageSectionModel _self;
  final $Res Function(_PageSectionModel) _then;

/// Create a copy of PageSectionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? order = null,Object? isEnabled = null,Object? data = null,}) {
  return _then(_PageSectionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
