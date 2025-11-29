// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pickup_responce.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PickupResponceData _$PickupResponceDataFromJson(Map<String, dynamic> json) {
  return _PickupResponceData.fromJson(json);
}

/// @nodoc
mixin _$PickupResponceData {
  bool get productPicked => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<String> get categoryIds => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  bool? get veg => throw _privateConstructorUsedError;
  String? get weightUnit => throw _privateConstructorUsedError;
  int? get storeSetQuantity => throw _privateConstructorUsedError;
  num get productQuantity => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  int? get discountPrice => throw _privateConstructorUsedError;
  int get storeSetPrice => throw _privateConstructorUsedError;
  int? get storeSetDiscountPrice => throw _privateConstructorUsedError;
  VariationMetaData? get variation => throw _privateConstructorUsedError;
  List<FlexiboxData>? get flexiboxData => throw _privateConstructorUsedError;

  /// Serializes this PickupResponceData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PickupResponceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PickupResponceDataCopyWith<PickupResponceData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PickupResponceDataCopyWith<$Res> {
  factory $PickupResponceDataCopyWith(
          PickupResponceData value, $Res Function(PickupResponceData) then) =
      _$PickupResponceDataCopyWithImpl<$Res, PickupResponceData>;
  @useResult
  $Res call(
      {bool productPicked,
      String name,
      List<String> categoryIds,
      List<String> images,
      String type,
      bool? veg,
      String? weightUnit,
      int? storeSetQuantity,
      num productQuantity,
      int price,
      int? discountPrice,
      int storeSetPrice,
      int? storeSetDiscountPrice,
      VariationMetaData? variation,
      List<FlexiboxData>? flexiboxData});

  $VariationMetaDataCopyWith<$Res>? get variation;
}

/// @nodoc
class _$PickupResponceDataCopyWithImpl<$Res, $Val extends PickupResponceData>
    implements $PickupResponceDataCopyWith<$Res> {
  _$PickupResponceDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PickupResponceData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productPicked = null,
    Object? name = null,
    Object? categoryIds = null,
    Object? images = null,
    Object? type = null,
    Object? veg = freezed,
    Object? weightUnit = freezed,
    Object? storeSetQuantity = freezed,
    Object? productQuantity = null,
    Object? price = null,
    Object? discountPrice = freezed,
    Object? storeSetPrice = null,
    Object? storeSetDiscountPrice = freezed,
    Object? variation = freezed,
    Object? flexiboxData = freezed,
  }) {
    return _then(_value.copyWith(
      productPicked: null == productPicked
          ? _value.productPicked
          : productPicked // ignore: cast_nullable_to_non_nullable
              as bool,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      categoryIds: null == categoryIds
          ? _value.categoryIds
          : categoryIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      veg: freezed == veg
          ? _value.veg
          : veg // ignore: cast_nullable_to_non_nullable
              as bool?,
      weightUnit: freezed == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as String?,
      storeSetQuantity: freezed == storeSetQuantity
          ? _value.storeSetQuantity
          : storeSetQuantity // ignore: cast_nullable_to_non_nullable
              as int?,
      productQuantity: null == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as num,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      storeSetPrice: null == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as int,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as VariationMetaData?,
      flexiboxData: freezed == flexiboxData
          ? _value.flexiboxData
          : flexiboxData // ignore: cast_nullable_to_non_nullable
              as List<FlexiboxData>?,
    ) as $Val);
  }

  /// Create a copy of PickupResponceData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VariationMetaDataCopyWith<$Res>? get variation {
    if (_value.variation == null) {
      return null;
    }

    return $VariationMetaDataCopyWith<$Res>(_value.variation!, (value) {
      return _then(_value.copyWith(variation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PickupResponceDataImplCopyWith<$Res>
    implements $PickupResponceDataCopyWith<$Res> {
  factory _$$PickupResponceDataImplCopyWith(_$PickupResponceDataImpl value,
          $Res Function(_$PickupResponceDataImpl) then) =
      __$$PickupResponceDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool productPicked,
      String name,
      List<String> categoryIds,
      List<String> images,
      String type,
      bool? veg,
      String? weightUnit,
      int? storeSetQuantity,
      num productQuantity,
      int price,
      int? discountPrice,
      int storeSetPrice,
      int? storeSetDiscountPrice,
      VariationMetaData? variation,
      List<FlexiboxData>? flexiboxData});

  @override
  $VariationMetaDataCopyWith<$Res>? get variation;
}

/// @nodoc
class __$$PickupResponceDataImplCopyWithImpl<$Res>
    extends _$PickupResponceDataCopyWithImpl<$Res, _$PickupResponceDataImpl>
    implements _$$PickupResponceDataImplCopyWith<$Res> {
  __$$PickupResponceDataImplCopyWithImpl(_$PickupResponceDataImpl _value,
      $Res Function(_$PickupResponceDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PickupResponceData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productPicked = null,
    Object? name = null,
    Object? categoryIds = null,
    Object? images = null,
    Object? type = null,
    Object? veg = freezed,
    Object? weightUnit = freezed,
    Object? storeSetQuantity = freezed,
    Object? productQuantity = null,
    Object? price = null,
    Object? discountPrice = freezed,
    Object? storeSetPrice = null,
    Object? storeSetDiscountPrice = freezed,
    Object? variation = freezed,
    Object? flexiboxData = freezed,
  }) {
    return _then(_$PickupResponceDataImpl(
      productPicked: null == productPicked
          ? _value.productPicked
          : productPicked // ignore: cast_nullable_to_non_nullable
              as bool,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      categoryIds: null == categoryIds
          ? _value._categoryIds
          : categoryIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      veg: freezed == veg
          ? _value.veg
          : veg // ignore: cast_nullable_to_non_nullable
              as bool?,
      weightUnit: freezed == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as String?,
      storeSetQuantity: freezed == storeSetQuantity
          ? _value.storeSetQuantity
          : storeSetQuantity // ignore: cast_nullable_to_non_nullable
              as int?,
      productQuantity: null == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as num,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      storeSetPrice: null == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as int,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as VariationMetaData?,
      flexiboxData: freezed == flexiboxData
          ? _value._flexiboxData
          : flexiboxData // ignore: cast_nullable_to_non_nullable
              as List<FlexiboxData>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PickupResponceDataImpl implements _PickupResponceData {
  const _$PickupResponceDataImpl(
      {required this.productPicked,
      required this.name,
      required final List<String> categoryIds,
      required final List<String> images,
      required this.type,
      this.veg,
      this.weightUnit,
      this.storeSetQuantity,
      required this.productQuantity,
      required this.price,
      this.discountPrice,
      required this.storeSetPrice,
      this.storeSetDiscountPrice,
      this.variation,
      final List<FlexiboxData>? flexiboxData})
      : _categoryIds = categoryIds,
        _images = images,
        _flexiboxData = flexiboxData;

  factory _$PickupResponceDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PickupResponceDataImplFromJson(json);

  @override
  final bool productPicked;
  @override
  final String name;
  final List<String> _categoryIds;
  @override
  List<String> get categoryIds {
    if (_categoryIds is EqualUnmodifiableListView) return _categoryIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categoryIds);
  }

  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final String type;
  @override
  final bool? veg;
  @override
  final String? weightUnit;
  @override
  final int? storeSetQuantity;
  @override
  final num productQuantity;
  @override
  final int price;
  @override
  final int? discountPrice;
  @override
  final int storeSetPrice;
  @override
  final int? storeSetDiscountPrice;
  @override
  final VariationMetaData? variation;
  final List<FlexiboxData>? _flexiboxData;
  @override
  List<FlexiboxData>? get flexiboxData {
    final value = _flexiboxData;
    if (value == null) return null;
    if (_flexiboxData is EqualUnmodifiableListView) return _flexiboxData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'PickupResponceData(productPicked: $productPicked, name: $name, categoryIds: $categoryIds, images: $images, type: $type, veg: $veg, weightUnit: $weightUnit, storeSetQuantity: $storeSetQuantity, productQuantity: $productQuantity, price: $price, discountPrice: $discountPrice, storeSetPrice: $storeSetPrice, storeSetDiscountPrice: $storeSetDiscountPrice, variation: $variation, flexiboxData: $flexiboxData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PickupResponceDataImpl &&
            (identical(other.productPicked, productPicked) ||
                other.productPicked == productPicked) &&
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
            (identical(other.productQuantity, productQuantity) ||
                other.productQuantity == productQuantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.discountPrice, discountPrice) ||
                other.discountPrice == discountPrice) &&
            (identical(other.storeSetPrice, storeSetPrice) ||
                other.storeSetPrice == storeSetPrice) &&
            (identical(other.storeSetDiscountPrice, storeSetDiscountPrice) ||
                other.storeSetDiscountPrice == storeSetDiscountPrice) &&
            (identical(other.variation, variation) ||
                other.variation == variation) &&
            const DeepCollectionEquality()
                .equals(other._flexiboxData, _flexiboxData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      productPicked,
      name,
      const DeepCollectionEquality().hash(_categoryIds),
      const DeepCollectionEquality().hash(_images),
      type,
      veg,
      weightUnit,
      storeSetQuantity,
      productQuantity,
      price,
      discountPrice,
      storeSetPrice,
      storeSetDiscountPrice,
      variation,
      const DeepCollectionEquality().hash(_flexiboxData));

  /// Create a copy of PickupResponceData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PickupResponceDataImplCopyWith<_$PickupResponceDataImpl> get copyWith =>
      __$$PickupResponceDataImplCopyWithImpl<_$PickupResponceDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PickupResponceDataImplToJson(
      this,
    );
  }
}

abstract class _PickupResponceData implements PickupResponceData {
  const factory _PickupResponceData(
      {required final bool productPicked,
      required final String name,
      required final List<String> categoryIds,
      required final List<String> images,
      required final String type,
      final bool? veg,
      final String? weightUnit,
      final int? storeSetQuantity,
      required final num productQuantity,
      required final int price,
      final int? discountPrice,
      required final int storeSetPrice,
      final int? storeSetDiscountPrice,
      final VariationMetaData? variation,
      final List<FlexiboxData>? flexiboxData}) = _$PickupResponceDataImpl;

  factory _PickupResponceData.fromJson(Map<String, dynamic> json) =
      _$PickupResponceDataImpl.fromJson;

  @override
  bool get productPicked;
  @override
  String get name;
  @override
  List<String> get categoryIds;
  @override
  List<String> get images;
  @override
  String get type;
  @override
  bool? get veg;
  @override
  String? get weightUnit;
  @override
  int? get storeSetQuantity;
  @override
  num get productQuantity;
  @override
  int get price;
  @override
  int? get discountPrice;
  @override
  int get storeSetPrice;
  @override
  int? get storeSetDiscountPrice;
  @override
  VariationMetaData? get variation;
  @override
  List<FlexiboxData>? get flexiboxData;

  /// Create a copy of PickupResponceData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PickupResponceDataImplCopyWith<_$PickupResponceDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VariationMetaData _$VariationMetaDataFromJson(Map<String, dynamic> json) {
  return _VariationMetaData.fromJson(json);
}

/// @nodoc
mixin _$VariationMetaData {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get style => throw _privateConstructorUsedError;
  String? get material => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  String? get shipping => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;
  String? get size => throw _privateConstructorUsedError;
  String? get weight => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  String? get ar => throw _privateConstructorUsedError;

  /// Serializes this VariationMetaData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VariationMetaData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VariationMetaDataCopyWith<VariationMetaData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VariationMetaDataCopyWith<$Res> {
  factory $VariationMetaDataCopyWith(
          VariationMetaData value, $Res Function(VariationMetaData) then) =
      _$VariationMetaDataCopyWithImpl<$Res, VariationMetaData>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String name,
      String? color,
      String? style,
      String? material,
      List<String> images,
      String? shipping,
      bool active,
      String? size,
      String? weight,
      String? createdBy,
      String? updatedBy,
      DateTime? createdAt,
      DateTime? updatedAt,
      DateTime? deletedAt,
      String? ar});
}

/// @nodoc
class _$VariationMetaDataCopyWithImpl<$Res, $Val extends VariationMetaData>
    implements $VariationMetaDataCopyWith<$Res> {
  _$VariationMetaDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VariationMetaData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? style = freezed,
    Object? material = freezed,
    Object? images = null,
    Object? shipping = freezed,
    Object? active = null,
    Object? size = freezed,
    Object? weight = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
    Object? ar = freezed,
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
      style: freezed == style
          ? _value.style
          : style // ignore: cast_nullable_to_non_nullable
              as String?,
      material: freezed == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      shipping: freezed == shipping
          ? _value.shipping
          : shipping // ignore: cast_nullable_to_non_nullable
              as String?,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      ar: freezed == ar
          ? _value.ar
          : ar // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VariationMetaDataImplCopyWith<$Res>
    implements $VariationMetaDataCopyWith<$Res> {
  factory _$$VariationMetaDataImplCopyWith(_$VariationMetaDataImpl value,
          $Res Function(_$VariationMetaDataImpl) then) =
      __$$VariationMetaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String name,
      String? color,
      String? style,
      String? material,
      List<String> images,
      String? shipping,
      bool active,
      String? size,
      String? weight,
      String? createdBy,
      String? updatedBy,
      DateTime? createdAt,
      DateTime? updatedAt,
      DateTime? deletedAt,
      String? ar});
}

/// @nodoc
class __$$VariationMetaDataImplCopyWithImpl<$Res>
    extends _$VariationMetaDataCopyWithImpl<$Res, _$VariationMetaDataImpl>
    implements _$$VariationMetaDataImplCopyWith<$Res> {
  __$$VariationMetaDataImplCopyWithImpl(_$VariationMetaDataImpl _value,
      $Res Function(_$VariationMetaDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of VariationMetaData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = freezed,
    Object? style = freezed,
    Object? material = freezed,
    Object? images = null,
    Object? shipping = freezed,
    Object? active = null,
    Object? size = freezed,
    Object? weight = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
    Object? ar = freezed,
  }) {
    return _then(_$VariationMetaDataImpl(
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
      style: freezed == style
          ? _value.style
          : style // ignore: cast_nullable_to_non_nullable
              as String?,
      material: freezed == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      shipping: freezed == shipping
          ? _value.shipping
          : shipping // ignore: cast_nullable_to_non_nullable
              as String?,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      ar: freezed == ar
          ? _value.ar
          : ar // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VariationMetaDataImpl implements _VariationMetaData {
  const _$VariationMetaDataImpl(
      {@JsonKey(name: '_id') required this.id,
      required this.name,
      this.color,
      this.style,
      this.material,
      required final List<String> images,
      this.shipping,
      required this.active,
      this.size,
      this.weight,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.ar})
      : _images = images;

  factory _$VariationMetaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$VariationMetaDataImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String name;
  @override
  final String? color;
  @override
  final String? style;
  @override
  final String? material;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final String? shipping;
  @override
  final bool active;
  @override
  final String? size;
  @override
  final String? weight;
  @override
  final String? createdBy;
  @override
  final String? updatedBy;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;
  @override
  final String? ar;

  @override
  String toString() {
    return 'VariationMetaData(id: $id, name: $name, color: $color, style: $style, material: $material, images: $images, shipping: $shipping, active: $active, size: $size, weight: $weight, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, ar: $ar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VariationMetaDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.style, style) || other.style == style) &&
            (identical(other.material, material) ||
                other.material == material) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.shipping, shipping) ||
                other.shipping == shipping) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.ar, ar) || other.ar == ar));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      color,
      style,
      material,
      const DeepCollectionEquality().hash(_images),
      shipping,
      active,
      size,
      weight,
      createdBy,
      updatedBy,
      createdAt,
      updatedAt,
      deletedAt,
      ar);

  /// Create a copy of VariationMetaData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VariationMetaDataImplCopyWith<_$VariationMetaDataImpl> get copyWith =>
      __$$VariationMetaDataImplCopyWithImpl<_$VariationMetaDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VariationMetaDataImplToJson(
      this,
    );
  }
}

abstract class _VariationMetaData implements VariationMetaData {
  const factory _VariationMetaData(
      {@JsonKey(name: '_id') required final String id,
      required final String name,
      final String? color,
      final String? style,
      final String? material,
      required final List<String> images,
      final String? shipping,
      required final bool active,
      final String? size,
      final String? weight,
      final String? createdBy,
      final String? updatedBy,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final DateTime? deletedAt,
      final String? ar}) = _$VariationMetaDataImpl;

  factory _VariationMetaData.fromJson(Map<String, dynamic> json) =
      _$VariationMetaDataImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get name;
  @override
  String? get color;
  @override
  String? get style;
  @override
  String? get material;
  @override
  List<String> get images;
  @override
  String? get shipping;
  @override
  bool get active;
  @override
  String? get size;
  @override
  String? get weight;
  @override
  String? get createdBy;
  @override
  String? get updatedBy;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;
  @override
  String? get ar;

  /// Create a copy of VariationMetaData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VariationMetaDataImplCopyWith<_$VariationMetaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
