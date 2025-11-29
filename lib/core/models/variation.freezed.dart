// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'variation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Variation _$VariationFromJson(Map<String, dynamic> json) {
  return _Variation.fromJson(json);
}

/// @nodoc
mixin _$Variation {
  @JsonKey(name: "_id")
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get size => throw _privateConstructorUsedError;
  String? get style => throw _privateConstructorUsedError;
  String? get parent => throw _privateConstructorUsedError;
  String? get material => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;
  String? get weight => throw _privateConstructorUsedError; // Batch? batch,
  String get batchId => throw _privateConstructorUsedError;
  num get price => throw _privateConstructorUsedError;
  num? get discountPrice => throw _privateConstructorUsedError;
  bool? get inStock => throw _privateConstructorUsedError;
  bool? get active => throw _privateConstructorUsedError;
  num get storeSetPrice => throw _privateConstructorUsedError;
  num? get storeSetDiscountPrice => throw _privateConstructorUsedError;

  /// Serializes this Variation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Variation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VariationCopyWith<Variation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VariationCopyWith<$Res> {
  factory $VariationCopyWith(Variation value, $Res Function(Variation) then) =
      _$VariationCopyWithImpl<$Res, Variation>;
  @useResult
  $Res call(
      {@JsonKey(name: "_id") String id,
      String name,
      String? color,
      String? size,
      String? style,
      String? parent,
      String? material,
      List<String>? images,
      String? weight,
      String batchId,
      num price,
      num? discountPrice,
      bool? inStock,
      bool? active,
      num storeSetPrice,
      num? storeSetDiscountPrice});
}

/// @nodoc
class _$VariationCopyWithImpl<$Res, $Val extends Variation>
    implements $VariationCopyWith<$Res> {
  _$VariationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Variation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? size = freezed,
    Object? style = freezed,
    Object? parent = freezed,
    Object? material = freezed,
    Object? images = freezed,
    Object? weight = freezed,
    Object? batchId = null,
    Object? price = null,
    Object? discountPrice = freezed,
    Object? inStock = freezed,
    Object? active = freezed,
    Object? storeSetPrice = null,
    Object? storeSetDiscountPrice = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      style: freezed == style
          ? _value.style
          : style // ignore: cast_nullable_to_non_nullable
              as String?,
      parent: freezed == parent
          ? _value.parent
          : parent // ignore: cast_nullable_to_non_nullable
              as String?,
      material: freezed == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      batchId: null == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as num,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as num?,
      inStock: freezed == inStock
          ? _value.inStock
          : inStock // ignore: cast_nullable_to_non_nullable
              as bool?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      storeSetPrice: null == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as num,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as num?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VariationImplCopyWith<$Res>
    implements $VariationCopyWith<$Res> {
  factory _$$VariationImplCopyWith(
          _$VariationImpl value, $Res Function(_$VariationImpl) then) =
      __$$VariationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "_id") String id,
      String name,
      String? color,
      String? size,
      String? style,
      String? parent,
      String? material,
      List<String>? images,
      String? weight,
      String batchId,
      num price,
      num? discountPrice,
      bool? inStock,
      bool? active,
      num storeSetPrice,
      num? storeSetDiscountPrice});
}

/// @nodoc
class __$$VariationImplCopyWithImpl<$Res>
    extends _$VariationCopyWithImpl<$Res, _$VariationImpl>
    implements _$$VariationImplCopyWith<$Res> {
  __$$VariationImplCopyWithImpl(
      _$VariationImpl _value, $Res Function(_$VariationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Variation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? size = freezed,
    Object? style = freezed,
    Object? parent = freezed,
    Object? material = freezed,
    Object? images = freezed,
    Object? weight = freezed,
    Object? batchId = null,
    Object? price = null,
    Object? discountPrice = freezed,
    Object? inStock = freezed,
    Object? active = freezed,
    Object? storeSetPrice = null,
    Object? storeSetDiscountPrice = freezed,
  }) {
    return _then(_$VariationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      style: freezed == style
          ? _value.style
          : style // ignore: cast_nullable_to_non_nullable
              as String?,
      parent: freezed == parent
          ? _value.parent
          : parent // ignore: cast_nullable_to_non_nullable
              as String?,
      material: freezed == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      batchId: null == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as num,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as num?,
      inStock: freezed == inStock
          ? _value.inStock
          : inStock // ignore: cast_nullable_to_non_nullable
              as bool?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      storeSetPrice: null == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as num,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as num?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VariationImpl implements _Variation {
  _$VariationImpl(
      {@JsonKey(name: "_id") required this.id,
      required this.name,
      this.color,
      this.size,
      this.style,
      this.parent,
      this.material,
      final List<String>? images,
      this.weight,
      required this.batchId,
      required this.price,
      this.discountPrice,
      this.inStock,
      this.active,
      required this.storeSetPrice,
      this.storeSetDiscountPrice})
      : _images = images;

  factory _$VariationImpl.fromJson(Map<String, dynamic> json) =>
      _$$VariationImplFromJson(json);

  @override
  @JsonKey(name: "_id")
  final String id;
  @override
  final String name;
  @override
  final String? color;
  @override
  final String? size;
  @override
  final String? style;
  @override
  final String? parent;
  @override
  final String? material;
  final List<String>? _images;
  @override
  List<String>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? weight;
// Batch? batch,
  @override
  final String batchId;
  @override
  final num price;
  @override
  final num? discountPrice;
  @override
  final bool? inStock;
  @override
  final bool? active;
  @override
  final num storeSetPrice;
  @override
  final num? storeSetDiscountPrice;

  @override
  String toString() {
    return 'Variation(id: $id, name: $name, color: $color, size: $size, style: $style, parent: $parent, material: $material, images: $images, weight: $weight, batchId: $batchId, price: $price, discountPrice: $discountPrice, inStock: $inStock, active: $active, storeSetPrice: $storeSetPrice, storeSetDiscountPrice: $storeSetDiscountPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VariationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.style, style) || other.style == style) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            (identical(other.material, material) ||
                other.material == material) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.discountPrice, discountPrice) ||
                other.discountPrice == discountPrice) &&
            (identical(other.inStock, inStock) || other.inStock == inStock) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.storeSetPrice, storeSetPrice) ||
                other.storeSetPrice == storeSetPrice) &&
            (identical(other.storeSetDiscountPrice, storeSetDiscountPrice) ||
                other.storeSetDiscountPrice == storeSetDiscountPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      color,
      size,
      style,
      parent,
      material,
      const DeepCollectionEquality().hash(_images),
      weight,
      batchId,
      price,
      discountPrice,
      inStock,
      active,
      storeSetPrice,
      storeSetDiscountPrice);

  /// Create a copy of Variation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VariationImplCopyWith<_$VariationImpl> get copyWith =>
      __$$VariationImplCopyWithImpl<_$VariationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VariationImplToJson(
      this,
    );
  }
}

abstract class _Variation implements Variation {
  factory _Variation(
      {@JsonKey(name: "_id") required final String id,
      required final String name,
      final String? color,
      final String? size,
      final String? style,
      final String? parent,
      final String? material,
      final List<String>? images,
      final String? weight,
      required final String batchId,
      required final num price,
      final num? discountPrice,
      final bool? inStock,
      final bool? active,
      required final num storeSetPrice,
      final num? storeSetDiscountPrice}) = _$VariationImpl;

  factory _Variation.fromJson(Map<String, dynamic> json) =
      _$VariationImpl.fromJson;

  @override
  @JsonKey(name: "_id")
  String get id;
  @override
  String get name;
  @override
  String? get color;
  @override
  String? get size;
  @override
  String? get style;
  @override
  String? get parent;
  @override
  String? get material;
  @override
  List<String>? get images;
  @override
  String? get weight; // Batch? batch,
  @override
  String get batchId;
  @override
  num get price;
  @override
  num? get discountPrice;
  @override
  bool? get inStock;
  @override
  bool? get active;
  @override
  num get storeSetPrice;
  @override
  num? get storeSetDiscountPrice;

  /// Create a copy of Variation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VariationImplCopyWith<_$VariationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
