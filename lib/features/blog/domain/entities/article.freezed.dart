// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Article {

 int get id; String get title; String? get tags; String? get category; String? get articleType; String? get publishDate; String? get previewImage; String get createdAt; ArticleDesigner? get designer;
/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleCopyWith<Article> get copyWith => _$ArticleCopyWithImpl<Article>(this as Article, _$identity);

  /// Serializes this Article to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Article;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Article&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.tags, _this.tags) || other.tags == _this.tags)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.articleType, _this.articleType) || other.articleType == _this.articleType)&&(identical(other.publishDate, _this.publishDate) || other.publishDate == _this.publishDate)&&(identical(other.previewImage, _this.previewImage) || other.previewImage == _this.previewImage)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.designer, _this.designer) || other.designer == _this.designer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Article;
  return Object.hash(runtimeType,_this.id,_this.title,_this.tags,_this.category,_this.articleType,_this.publishDate,_this.previewImage,_this.createdAt,_this.designer);
}

@override
String toString() {
  final _this = this as Article;
  return 'Article(id: ${_this.id}, title: ${_this.title}, tags: ${_this.tags}, category: ${_this.category}, articleType: ${_this.articleType}, publishDate: ${_this.publishDate}, previewImage: ${_this.previewImage}, createdAt: ${_this.createdAt}, designer: ${_this.designer})';
}


}

/// @nodoc
abstract mixin class $ArticleCopyWith<$Res>  {
  factory $ArticleCopyWith(Article value, $Res Function(Article) _then) = _$ArticleCopyWithImpl;
@useResult
$Res call({
 int id, String title, String? tags, String? category, String? articleType, String? publishDate, String? previewImage, String createdAt, ArticleDesigner? designer
});


$ArticleDesignerCopyWith<$Res>? get designer;

}
/// @nodoc
class _$ArticleCopyWithImpl<$Res>
    implements $ArticleCopyWith<$Res> {
  _$ArticleCopyWithImpl(this._self, this._then);

  final Article _self;
  final $Res Function(Article) _then;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? tags = freezed,Object? category = freezed,Object? articleType = freezed,Object? publishDate = freezed,Object? previewImage = freezed,Object? createdAt = null,Object? designer = freezed,}) {
  return _then(Article(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,articleType: freezed == articleType ? _self.articleType : articleType // ignore: cast_nullable_to_non_nullable
as String?,publishDate: freezed == publishDate ? _self.publishDate : publishDate // ignore: cast_nullable_to_non_nullable
as String?,previewImage: freezed == previewImage ? _self.previewImage : previewImage // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,designer: freezed == designer ? _self.designer : designer // ignore: cast_nullable_to_non_nullable
as ArticleDesigner?,
  ));
}
/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleDesignerCopyWith<$Res>? get designer {
    if (_self.designer == null) {
    return null;
  }

  return $ArticleDesignerCopyWith<$Res>(_self.designer!, (value) {
    return _then(_self.copyWith(designer: value));
  });
}
}


/// Adds pattern-matching-related methods to [Article].
extension ArticlePatterns on Article {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Article value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Article() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Article value)  $default,){
final _that = this;
switch (_that) {
case _Article():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Article value)?  $default,){
final _that = this;
switch (_that) {
case _Article() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String? tags,  String? category,  String? articleType,  String? publishDate,  String? previewImage,  String createdAt,  ArticleDesigner? designer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Article() when $default != null:
return $default(_that.id,_that.title,_that.tags,_that.category,_that.articleType,_that.publishDate,_that.previewImage,_that.createdAt,_that.designer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String? tags,  String? category,  String? articleType,  String? publishDate,  String? previewImage,  String createdAt,  ArticleDesigner? designer)  $default,) {final _that = this;
switch (_that) {
case _Article():
return $default(_that.id,_that.title,_that.tags,_that.category,_that.articleType,_that.publishDate,_that.previewImage,_that.createdAt,_that.designer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String? tags,  String? category,  String? articleType,  String? publishDate,  String? previewImage,  String createdAt,  ArticleDesigner? designer)?  $default,) {final _that = this;
switch (_that) {
case _Article() when $default != null:
return $default(_that.id,_that.title,_that.tags,_that.category,_that.articleType,_that.publishDate,_that.previewImage,_that.createdAt,_that.designer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Article implements Article {
  const _Article({required this.id, required this.title, this.tags, this.category, this.articleType, this.publishDate, this.previewImage, required this.createdAt, this.designer});
  factory _Article.fromJson(Map<String, dynamic> json) => _$ArticleFromJson(json);

@override final  int id;
@override final  String title;
@override final  String? tags;
@override final  String? category;
@override final  String? articleType;
@override final  String? publishDate;
@override final  String? previewImage;
@override final  String createdAt;
@override final  ArticleDesigner? designer;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleCopyWith<_Article> get copyWith => __$ArticleCopyWithImpl<_Article>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Article&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.category, category) || other.category == category)&&(identical(other.articleType, articleType) || other.articleType == articleType)&&(identical(other.publishDate, publishDate) || other.publishDate == publishDate)&&(identical(other.previewImage, previewImage) || other.previewImage == previewImage)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.designer, designer) || other.designer == designer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,tags,category,articleType,publishDate,previewImage,createdAt,designer);
}

@override
String toString() {
    return 'Article(id: $id, title: $title, tags: $tags, category: $category, articleType: $articleType, publishDate: $publishDate, previewImage: $previewImage, createdAt: $createdAt, designer: $designer)';
}


}

/// @nodoc
abstract mixin class _$ArticleCopyWith<$Res> implements $ArticleCopyWith<$Res> {
  factory _$ArticleCopyWith(_Article value, $Res Function(_Article) _then) = __$ArticleCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String? tags, String? category, String? articleType, String? publishDate, String? previewImage, String createdAt, ArticleDesigner? designer
});


@override $ArticleDesignerCopyWith<$Res>? get designer;

}
/// @nodoc
class __$ArticleCopyWithImpl<$Res>
    implements _$ArticleCopyWith<$Res> {
  __$ArticleCopyWithImpl(this._self, this._then);

  final _Article _self;
  final $Res Function(_Article) _then;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? tags = freezed,Object? category = freezed,Object? articleType = freezed,Object? publishDate = freezed,Object? previewImage = freezed,Object? createdAt = null,Object? designer = freezed,}) {
  return _then(_Article(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,articleType: freezed == articleType ? _self.articleType : articleType // ignore: cast_nullable_to_non_nullable
as String?,publishDate: freezed == publishDate ? _self.publishDate : publishDate // ignore: cast_nullable_to_non_nullable
as String?,previewImage: freezed == previewImage ? _self.previewImage : previewImage // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,designer: freezed == designer ? _self.designer : designer // ignore: cast_nullable_to_non_nullable
as ArticleDesigner?,
  ));
}

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleDesignerCopyWith<$Res>? get designer {
    if (_self.designer == null) {
    return null;
  }

  return $ArticleDesignerCopyWith<$Res>(_self.designer!, (value) {
    return _then(_self.copyWith(designer: value));
  });
}
}


/// @nodoc
mixin _$ArticleDesigner {

 int get id; String get name;
/// Create a copy of ArticleDesigner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleDesignerCopyWith<ArticleDesigner> get copyWith => _$ArticleDesignerCopyWithImpl<ArticleDesigner>(this as ArticleDesigner, _$identity);

  /// Serializes this ArticleDesigner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArticleDesigner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleDesigner&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArticleDesigner;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ArticleDesigner;
  return 'ArticleDesigner(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ArticleDesignerCopyWith<$Res>  {
  factory $ArticleDesignerCopyWith(ArticleDesigner value, $Res Function(ArticleDesigner) _then) = _$ArticleDesignerCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$ArticleDesignerCopyWithImpl<$Res>
    implements $ArticleDesignerCopyWith<$Res> {
  _$ArticleDesignerCopyWithImpl(this._self, this._then);

  final ArticleDesigner _self;
  final $Res Function(ArticleDesigner) _then;

/// Create a copy of ArticleDesigner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ArticleDesigner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleDesigner].
extension ArticleDesignerPatterns on ArticleDesigner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleDesigner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleDesigner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleDesigner value)  $default,){
final _that = this;
switch (_that) {
case _ArticleDesigner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleDesigner value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleDesigner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleDesigner() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _ArticleDesigner():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ArticleDesigner() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleDesigner implements ArticleDesigner {
  const _ArticleDesigner({required this.id, required this.name});
  factory _ArticleDesigner.fromJson(Map<String, dynamic> json) => _$ArticleDesignerFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of ArticleDesigner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleDesignerCopyWith<_ArticleDesigner> get copyWith => __$ArticleDesignerCopyWithImpl<_ArticleDesigner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleDesignerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleDesigner&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ArticleDesigner(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ArticleDesignerCopyWith<$Res> implements $ArticleDesignerCopyWith<$Res> {
  factory _$ArticleDesignerCopyWith(_ArticleDesigner value, $Res Function(_ArticleDesigner) _then) = __$ArticleDesignerCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$ArticleDesignerCopyWithImpl<$Res>
    implements _$ArticleDesignerCopyWith<$Res> {
  __$ArticleDesignerCopyWithImpl(this._self, this._then);

  final _ArticleDesigner _self;
  final $Res Function(_ArticleDesigner) _then;

/// Create a copy of ArticleDesigner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ArticleDesigner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
