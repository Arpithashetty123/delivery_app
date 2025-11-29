// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_order_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ConfirmOrderProduct _$ConfirmOrderProductFromJson(Map<String, dynamic> json) {
  return _ConfirmOrderProduct.fromJson(json);
}

/// @nodoc
mixin _$ConfirmOrderProduct {
  String get name => throw _privateConstructorUsedError;
  List<String> get categoryIds => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  bool? get veg => throw _privateConstructorUsedError;
  String? get weightUnit => throw _privateConstructorUsedError;
  int get storeSetQuantity => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  double? get discountPrice => throw _privateConstructorUsedError;
  double? get storeSetPrice => throw _privateConstructorUsedError;
  double? get storeSetDiscountPrice => throw _privateConstructorUsedError;
  Variation? get variation => throw _privateConstructorUsedError;

  /// Serializes this ConfirmOrderProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConfirmOrderProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConfirmOrderProductCopyWith<ConfirmOrderProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConfirmOrderProductCopyWith<$Res> {
  factory $ConfirmOrderProductCopyWith(
          ConfirmOrderProduct value, $Res Function(ConfirmOrderProduct) then) =
      _$ConfirmOrderProductCopyWithImpl<$Res, ConfirmOrderProduct>;
  @useResult
  $Res call(
      {String name,
      List<String> categoryIds,
      List<String>? images,
      String? type,
      bool? veg,
      String? weightUnit,
      int storeSetQuantity,
      double price,
      double? discountPrice,
      double? storeSetPrice,
      double? storeSetDiscountPrice,
      Variation? variation});

  $VariationCopyWith<$Res>? get variation;
}

/// @nodoc
class _$ConfirmOrderProductCopyWithImpl<$Res, $Val extends ConfirmOrderProduct>
    implements $ConfirmOrderProductCopyWith<$Res> {
  _$ConfirmOrderProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConfirmOrderProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? categoryIds = null,
    Object? images = freezed,
    Object? type = freezed,
    Object? veg = freezed,
    Object? weightUnit = freezed,
    Object? storeSetQuantity = null,
    Object? price = null,
    Object? discountPrice = freezed,
    Object? storeSetPrice = freezed,
    Object? storeSetDiscountPrice = freezed,
    Object? variation = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      categoryIds: null == categoryIds
          ? _value.categoryIds
          : categoryIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      veg: freezed == veg
          ? _value.veg
          : veg // ignore: cast_nullable_to_non_nullable
              as bool?,
      weightUnit: freezed == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as String?,
      storeSetQuantity: null == storeSetQuantity
          ? _value.storeSetQuantity
          : storeSetQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      storeSetPrice: freezed == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as Variation?,
    ) as $Val);
  }

  /// Create a copy of ConfirmOrderProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VariationCopyWith<$Res>? get variation {
    if (_value.variation == null) {
      return null;
    }

    return $VariationCopyWith<$Res>(_value.variation!, (value) {
      return _then(_value.copyWith(variation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ConfirmOrderProductImplCopyWith<$Res>
    implements $ConfirmOrderProductCopyWith<$Res> {
  factory _$$ConfirmOrderProductImplCopyWith(_$ConfirmOrderProductImpl value,
          $Res Function(_$ConfirmOrderProductImpl) then) =
      __$$ConfirmOrderProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      List<String> categoryIds,
      List<String>? images,
      String? type,
      bool? veg,
      String? weightUnit,
      int storeSetQuantity,
      double price,
      double? discountPrice,
      double? storeSetPrice,
      double? storeSetDiscountPrice,
      Variation? variation});

  @override
  $VariationCopyWith<$Res>? get variation;
}

/// @nodoc
class __$$ConfirmOrderProductImplCopyWithImpl<$Res>
    extends _$ConfirmOrderProductCopyWithImpl<$Res, _$ConfirmOrderProductImpl>
    implements _$$ConfirmOrderProductImplCopyWith<$Res> {
  __$$ConfirmOrderProductImplCopyWithImpl(_$ConfirmOrderProductImpl _value,
      $Res Function(_$ConfirmOrderProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConfirmOrderProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? categoryIds = null,
    Object? images = freezed,
    Object? type = freezed,
    Object? veg = freezed,
    Object? weightUnit = freezed,
    Object? storeSetQuantity = null,
    Object? price = null,
    Object? discountPrice = freezed,
    Object? storeSetPrice = freezed,
    Object? storeSetDiscountPrice = freezed,
    Object? variation = freezed,
  }) {
    return _then(_$ConfirmOrderProductImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      categoryIds: null == categoryIds
          ? _value._categoryIds
          : categoryIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      images: freezed == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      veg: freezed == veg
          ? _value.veg
          : veg // ignore: cast_nullable_to_non_nullable
              as bool?,
      weightUnit: freezed == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as String?,
      storeSetQuantity: null == storeSetQuantity
          ? _value.storeSetQuantity
          : storeSetQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      storeSetPrice: freezed == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as Variation?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConfirmOrderProductImpl implements _ConfirmOrderProduct {
  const _$ConfirmOrderProductImpl(
      {required this.name,
      required final List<String> categoryIds,
      final List<String>? images,
      this.type,
      this.veg,
      this.weightUnit,
      required this.storeSetQuantity,
      required this.price,
      this.discountPrice,
      this.storeSetPrice,
      this.storeSetDiscountPrice,
      this.variation})
      : _categoryIds = categoryIds,
        _images = images;

  factory _$ConfirmOrderProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConfirmOrderProductImplFromJson(json);

  @override
  final String name;
  final List<String> _categoryIds;
  @override
  List<String> get categoryIds {
    if (_categoryIds is EqualUnmodifiableListView) return _categoryIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categoryIds);
  }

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
  final String? type;
  @override
  final bool? veg;
  @override
  final String? weightUnit;
  @override
  final int storeSetQuantity;
  @override
  final double price;
  @override
  final double? discountPrice;
  @override
  final double? storeSetPrice;
  @override
  final double? storeSetDiscountPrice;
  @override
  final Variation? variation;

  @override
  String toString() {
    return 'ConfirmOrderProduct(name: $name, categoryIds: $categoryIds, images: $images, type: $type, veg: $veg, weightUnit: $weightUnit, storeSetQuantity: $storeSetQuantity, price: $price, discountPrice: $discountPrice, storeSetPrice: $storeSetPrice, storeSetDiscountPrice: $storeSetDiscountPrice, variation: $variation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConfirmOrderProductImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._categoryIds, _categoryIds) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.veg, veg) || other.veg == veg) &&
            (identical(other.weightUnit, weightUnit) ||
                other.weightUnit == weightUnit) &&
            (identical(other.storeSetQuantity, storeSetQuantity) ||
                other.storeSetQuantity == storeSetQuantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.discountPrice, discountPrice) ||
                other.discountPrice == discountPrice) &&
            (identical(other.storeSetPrice, storeSetPrice) ||
                other.storeSetPrice == storeSetPrice) &&
            (identical(other.storeSetDiscountPrice, storeSetDiscountPrice) ||
                other.storeSetDiscountPrice == storeSetDiscountPrice) &&
            (identical(other.variation, variation) ||
                other.variation == variation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      const DeepCollectionEquality().hash(_categoryIds),
      const DeepCollectionEquality().hash(_images),
      type,
      veg,
      weightUnit,
      storeSetQuantity,
      price,
      discountPrice,
      storeSetPrice,
      storeSetDiscountPrice,
      variation);

  /// Create a copy of ConfirmOrderProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConfirmOrderProductImplCopyWith<_$ConfirmOrderProductImpl> get copyWith =>
      __$$ConfirmOrderProductImplCopyWithImpl<_$ConfirmOrderProductImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConfirmOrderProductImplToJson(
      this,
    );
  }
}

abstract class _ConfirmOrderProduct implements ConfirmOrderProduct {
  const factory _ConfirmOrderProduct(
      {required final String name,
      required final List<String> categoryIds,
      final List<String>? images,
      final String? type,
      final bool? veg,
      final String? weightUnit,
      required final int storeSetQuantity,
      required final double price,
      final double? discountPrice,
      final double? storeSetPrice,
      final double? storeSetDiscountPrice,
      final Variation? variation}) = _$ConfirmOrderProductImpl;

  factory _ConfirmOrderProduct.fromJson(Map<String, dynamic> json) =
      _$ConfirmOrderProductImpl.fromJson;

  @override
  String get name;
  @override
  List<String> get categoryIds;
  @override
  List<String>? get images;
  @override
  String? get type;
  @override
  bool? get veg;
  @override
  String? get weightUnit;
  @override
  int get storeSetQuantity;
  @override
  double get price;
  @override
  double? get discountPrice;
  @override
  double? get storeSetPrice;
  @override
  double? get storeSetDiscountPrice;
  @override
  Variation? get variation;

  /// Create a copy of ConfirmOrderProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConfirmOrderProductImplCopyWith<_$ConfirmOrderProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
