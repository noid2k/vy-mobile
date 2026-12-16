// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Product {

 int get id; String get name; String? get description; String? get details; int? get quantity; String? get sizing; double? get price; String? get category; String? get size; List<ProductDesigner> get designers; List<FileModel> get files; ProductItemType? get itemType;
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCopyWith<Product> get copyWith => _$ProductCopyWithImpl<Product>(this as Product, _$identity);

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Product;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Product&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.details, _this.details) || other.details == _this.details)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.sizing, _this.sizing) || other.sizing == _this.sizing)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.size, _this.size) || other.size == _this.size)&&const DeepCollectionEquality().equals(other.designers, _this.designers)&&const DeepCollectionEquality().equals(other.files, _this.files)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Product;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.details,_this.quantity,_this.sizing,_this.price,_this.category,_this.size,const DeepCollectionEquality().hash(_this.designers),const DeepCollectionEquality().hash(_this.files),_this.itemType);
}

@override
String toString() {
  final _this = this as Product;
  return 'Product(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, details: ${_this.details}, quantity: ${_this.quantity}, sizing: ${_this.sizing}, price: ${_this.price}, category: ${_this.category}, size: ${_this.size}, designers: ${_this.designers}, files: ${_this.files}, itemType: ${_this.itemType})';
}


}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res>  {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) = _$ProductCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description, String? details, int? quantity, String? sizing, double? price, String? category, String? size, List<ProductDesigner> designers, List<FileModel> files, ProductItemType? itemType
});


$ProductItemTypeCopyWith<$Res>? get itemType;

}
/// @nodoc
class _$ProductCopyWithImpl<$Res>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? details = freezed,Object? quantity = freezed,Object? sizing = freezed,Object? price = freezed,Object? category = freezed,Object? size = freezed,Object? designers = null,Object? files = null,Object? itemType = freezed,}) {
  return _then(Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,sizing: freezed == sizing ? _self.sizing : sizing // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,designers: null == designers ? _self.designers : designers // ignore: cast_nullable_to_non_nullable
as List<ProductDesigner>,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<FileModel>,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ProductItemType?,
  ));
}
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductItemTypeCopyWith<$Res>? get itemType {
    if (_self.itemType == null) {
    return null;
  }

  return $ProductItemTypeCopyWith<$Res>(_self.itemType!, (value) {
    return _then(_self.copyWith(itemType: value));
  });
}
}


/// Adds pattern-matching-related methods to [Product].
extension ProductPatterns on Product {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Product value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Product value)  $default,){
final _that = this;
switch (_that) {
case _Product():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Product value)?  $default,){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  String? details,  int? quantity,  String? sizing,  double? price,  String? category,  String? size,  List<ProductDesigner> designers,  List<FileModel> files,  ProductItemType? itemType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.details,_that.quantity,_that.sizing,_that.price,_that.category,_that.size,_that.designers,_that.files,_that.itemType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  String? details,  int? quantity,  String? sizing,  double? price,  String? category,  String? size,  List<ProductDesigner> designers,  List<FileModel> files,  ProductItemType? itemType)  $default,) {final _that = this;
switch (_that) {
case _Product():
return $default(_that.id,_that.name,_that.description,_that.details,_that.quantity,_that.sizing,_that.price,_that.category,_that.size,_that.designers,_that.files,_that.itemType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description,  String? details,  int? quantity,  String? sizing,  double? price,  String? category,  String? size,  List<ProductDesigner> designers,  List<FileModel> files,  ProductItemType? itemType)?  $default,) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.details,_that.quantity,_that.sizing,_that.price,_that.category,_that.size,_that.designers,_that.files,_that.itemType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Product implements Product {
  const _Product({required this.id, required this.name, this.description, this.details, this.quantity, this.sizing, this.price, this.category, this.size,  List<ProductDesigner> designers = const [],  List<FileModel> files = const [], this.itemType}): _designers = designers,_files = files;
  factory _Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? description;
@override final  String? details;
@override final  int? quantity;
@override final  String? sizing;
@override final  double? price;
@override final  String? category;
@override final  String? size;
 final  List<ProductDesigner> _designers;
@override@JsonKey() List<ProductDesigner> get designers {
  if (_designers is EqualUnmodifiableListView) return _designers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_designers);
}

 final  List<FileModel> _files;
@override@JsonKey() List<FileModel> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

@override final  ProductItemType? itemType;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCopyWith<_Product> get copyWith => __$ProductCopyWithImpl<_Product>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Product&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.details, details) || other.details == details)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.sizing, sizing) || other.sizing == sizing)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.size, size) || other.size == size)&&const DeepCollectionEquality().equals(other.designers, _designers)&&const DeepCollectionEquality().equals(other.files, _files)&&(identical(other.itemType, itemType) || other.itemType == itemType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,details,quantity,sizing,price,category,size,const DeepCollectionEquality().hash(_designers),const DeepCollectionEquality().hash(_files),itemType);
}

@override
String toString() {
    return 'Product(id: $id, name: $name, description: $description, details: $details, quantity: $quantity, sizing: $sizing, price: $price, category: $category, size: $size, designers: $designers, files: $files, itemType: $itemType)';
}


}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) = __$ProductCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description, String? details, int? quantity, String? sizing, double? price, String? category, String? size, List<ProductDesigner> designers, List<FileModel> files, ProductItemType? itemType
});


@override $ProductItemTypeCopyWith<$Res>? get itemType;

}
/// @nodoc
class __$ProductCopyWithImpl<$Res>
    implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? details = freezed,Object? quantity = freezed,Object? sizing = freezed,Object? price = freezed,Object? category = freezed,Object? size = freezed,Object? designers = null,Object? files = null,Object? itemType = freezed,}) {
  return _then(_Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,sizing: freezed == sizing ? _self.sizing : sizing // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,designers: null == designers ? _self._designers : designers // ignore: cast_nullable_to_non_nullable
as List<ProductDesigner>,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<FileModel>,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ProductItemType?,
  ));
}

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductItemTypeCopyWith<$Res>? get itemType {
    if (_self.itemType == null) {
    return null;
  }

  return $ProductItemTypeCopyWith<$Res>(_self.itemType!, (value) {
    return _then(_self.copyWith(itemType: value));
  });
}
}


/// @nodoc
mixin _$ProductDesigner {

 int get id; String get name;
/// Create a copy of ProductDesigner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDesignerCopyWith<ProductDesigner> get copyWith => _$ProductDesignerCopyWithImpl<ProductDesigner>(this as ProductDesigner, _$identity);

  /// Serializes this ProductDesigner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDesigner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDesigner&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDesigner;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ProductDesigner;
  return 'ProductDesigner(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ProductDesignerCopyWith<$Res>  {
  factory $ProductDesignerCopyWith(ProductDesigner value, $Res Function(ProductDesigner) _then) = _$ProductDesignerCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$ProductDesignerCopyWithImpl<$Res>
    implements $ProductDesignerCopyWith<$Res> {
  _$ProductDesignerCopyWithImpl(this._self, this._then);

  final ProductDesigner _self;
  final $Res Function(ProductDesigner) _then;

/// Create a copy of ProductDesigner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ProductDesigner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductDesigner].
extension ProductDesignerPatterns on ProductDesigner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDesigner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDesigner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDesigner value)  $default,){
final _that = this;
switch (_that) {
case _ProductDesigner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDesigner value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDesigner() when $default != null:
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
case _ProductDesigner() when $default != null:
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
case _ProductDesigner():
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
case _ProductDesigner() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDesigner implements ProductDesigner {
  const _ProductDesigner({required this.id, required this.name});
  factory _ProductDesigner.fromJson(Map<String, dynamic> json) => _$ProductDesignerFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of ProductDesigner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDesignerCopyWith<_ProductDesigner> get copyWith => __$ProductDesignerCopyWithImpl<_ProductDesigner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDesignerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDesigner&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ProductDesigner(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ProductDesignerCopyWith<$Res> implements $ProductDesignerCopyWith<$Res> {
  factory _$ProductDesignerCopyWith(_ProductDesigner value, $Res Function(_ProductDesigner) _then) = __$ProductDesignerCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$ProductDesignerCopyWithImpl<$Res>
    implements _$ProductDesignerCopyWith<$Res> {
  __$ProductDesignerCopyWithImpl(this._self, this._then);

  final _ProductDesigner _self;
  final $Res Function(_ProductDesigner) _then;

/// Create a copy of ProductDesigner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ProductDesigner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProductItemType {

 int get id; String get name;
/// Create a copy of ProductItemType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductItemTypeCopyWith<ProductItemType> get copyWith => _$ProductItemTypeCopyWithImpl<ProductItemType>(this as ProductItemType, _$identity);

  /// Serializes this ProductItemType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductItemType;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductItemType&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductItemType;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ProductItemType;
  return 'ProductItemType(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ProductItemTypeCopyWith<$Res>  {
  factory $ProductItemTypeCopyWith(ProductItemType value, $Res Function(ProductItemType) _then) = _$ProductItemTypeCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$ProductItemTypeCopyWithImpl<$Res>
    implements $ProductItemTypeCopyWith<$Res> {
  _$ProductItemTypeCopyWithImpl(this._self, this._then);

  final ProductItemType _self;
  final $Res Function(ProductItemType) _then;

/// Create a copy of ProductItemType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ProductItemType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductItemType].
extension ProductItemTypePatterns on ProductItemType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductItemType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductItemType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductItemType value)  $default,){
final _that = this;
switch (_that) {
case _ProductItemType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductItemType value)?  $default,){
final _that = this;
switch (_that) {
case _ProductItemType() when $default != null:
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
case _ProductItemType() when $default != null:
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
case _ProductItemType():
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
case _ProductItemType() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductItemType implements ProductItemType {
  const _ProductItemType({required this.id, required this.name});
  factory _ProductItemType.fromJson(Map<String, dynamic> json) => _$ProductItemTypeFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of ProductItemType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductItemTypeCopyWith<_ProductItemType> get copyWith => __$ProductItemTypeCopyWithImpl<_ProductItemType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductItemTypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductItemType&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ProductItemType(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ProductItemTypeCopyWith<$Res> implements $ProductItemTypeCopyWith<$Res> {
  factory _$ProductItemTypeCopyWith(_ProductItemType value, $Res Function(_ProductItemType) _then) = __$ProductItemTypeCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$ProductItemTypeCopyWithImpl<$Res>
    implements _$ProductItemTypeCopyWith<$Res> {
  __$ProductItemTypeCopyWithImpl(this._self, this._then);

  final _ProductItemType _self;
  final $Res Function(_ProductItemType) _then;

/// Create a copy of ProductItemType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ProductItemType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
