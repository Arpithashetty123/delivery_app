// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_item_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionItemData _$SubscriptionItemDataFromJson(Map<String, dynamic> json) {
  return _SubscriptionItemData.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionItemData {
  String get name => throw _privateConstructorUsedError;
  List<String> get categoryIds => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  dynamic? get veg => throw _privateConstructorUsedError;
  dynamic? get weightUnit => throw _privateConstructorUsedError;
  int? get storeSetQuantity => throw _privateConstructorUsedError;
  int? get price => throw _privateConstructorUsedError;
  int? get discountPrice => throw _privateConstructorUsedError;
  int? get storeSetPrice => throw _privateConstructorUsedError;
  dynamic get storeSetDiscountPrice => throw _privateConstructorUsedError;
  List<FlexiboxData>? get flexiboxData => throw _privateConstructorUsedError;
  VariationMetaData? get variation => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionItemData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionItemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionItemDataCopyWith<SubscriptionItemData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionItemDataCopyWith<$Res> {
  factory $SubscriptionItemDataCopyWith(SubscriptionItemData value,
          $Res Function(SubscriptionItemData) then) =
      _$SubscriptionItemDataCopyWithImpl<$Res, SubscriptionItemData>;
  @useResult
  $Res call(
      {String name,
      List<String> categoryIds,
      List<String> images,
      String type,
      dynamic? veg,
      dynamic? weightUnit,
      int? storeSetQuantity,
      int? price,
      int? discountPrice,
      int? storeSetPrice,
      dynamic storeSetDiscountPrice,
      List<FlexiboxData>? flexiboxData,
      VariationMetaData? variation});

  $VariationMetaDataCopyWith<$Res>? get variation;
}

/// @nodoc
class _$SubscriptionItemDataCopyWithImpl<$Res,
        $Val extends SubscriptionItemData>
    implements $SubscriptionItemDataCopyWith<$Res> {
  _$SubscriptionItemDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionItemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? categoryIds = null,
    Object? images = null,
    Object? type = null,
    Object? veg = freezed,
    Object? weightUnit = freezed,
    Object? storeSetQuantity = freezed,
    Object? price = freezed,
    Object? discountPrice = freezed,
    Object? storeSetPrice = freezed,
    Object? storeSetDiscountPrice = freezed,
    Object? flexiboxData = freezed,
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
              as dynamic?,
      weightUnit: freezed == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as dynamic?,
      storeSetQuantity: freezed == storeSetQuantity
          ? _value.storeSetQuantity
          : storeSetQuantity // ignore: cast_nullable_to_non_nullable
              as int?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int?,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      storeSetPrice: freezed == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      flexiboxData: freezed == flexiboxData
          ? _value.flexiboxData
          : flexiboxData // ignore: cast_nullable_to_non_nullable
              as List<FlexiboxData>?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as VariationMetaData?,
    ) as $Val);
  }

  /// Create a copy of SubscriptionItemData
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
abstract class _$$SubscriptionItemDataImplCopyWith<$Res>
    implements $SubscriptionItemDataCopyWith<$Res> {
  factory _$$SubscriptionItemDataImplCopyWith(_$SubscriptionItemDataImpl value,
          $Res Function(_$SubscriptionItemDataImpl) then) =
      __$$SubscriptionItemDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      List<String> categoryIds,
      List<String> images,
      String type,
      dynamic? veg,
      dynamic? weightUnit,
      int? storeSetQuantity,
      int? price,
      int? discountPrice,
      int? storeSetPrice,
      dynamic storeSetDiscountPrice,
      List<FlexiboxData>? flexiboxData,
      VariationMetaData? variation});

  @override
  $VariationMetaDataCopyWith<$Res>? get variation;
}

/// @nodoc
class __$$SubscriptionItemDataImplCopyWithImpl<$Res>
    extends _$SubscriptionItemDataCopyWithImpl<$Res, _$SubscriptionItemDataImpl>
    implements _$$SubscriptionItemDataImplCopyWith<$Res> {
  __$$SubscriptionItemDataImplCopyWithImpl(_$SubscriptionItemDataImpl _value,
      $Res Function(_$SubscriptionItemDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionItemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? categoryIds = null,
    Object? images = null,
    Object? type = null,
    Object? veg = freezed,
    Object? weightUnit = freezed,
    Object? storeSetQuantity = freezed,
    Object? price = freezed,
    Object? discountPrice = freezed,
    Object? storeSetPrice = freezed,
    Object? storeSetDiscountPrice = freezed,
    Object? flexiboxData = freezed,
    Object? variation = freezed,
  }) {
    return _then(_$SubscriptionItemDataImpl(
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
              as dynamic?,
      weightUnit: freezed == weightUnit
          ? _value.weightUnit
          : weightUnit // ignore: cast_nullable_to_non_nullable
              as dynamic?,
      storeSetQuantity: freezed == storeSetQuantity
          ? _value.storeSetQuantity
          : storeSetQuantity // ignore: cast_nullable_to_non_nullable
              as int?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int?,
      discountPrice: freezed == discountPrice
          ? _value.discountPrice
          : discountPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      storeSetPrice: freezed == storeSetPrice
          ? _value.storeSetPrice
          : storeSetPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      storeSetDiscountPrice: freezed == storeSetDiscountPrice
          ? _value.storeSetDiscountPrice
          : storeSetDiscountPrice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      flexiboxData: freezed == flexiboxData
          ? _value._flexiboxData
          : flexiboxData // ignore: cast_nullable_to_non_nullable
              as List<FlexiboxData>?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as VariationMetaData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionItemDataImpl implements _SubscriptionItemData {
  const _$SubscriptionItemDataImpl(
      {required this.name,
      required final List<String> categoryIds,
      required final List<String> images,
      required this.type,
      this.veg,
      this.weightUnit,
      this.storeSetQuantity,
      this.price,
      this.discountPrice,
      this.storeSetPrice,
      this.storeSetDiscountPrice,
      final List<FlexiboxData>? flexiboxData,
      this.variation})
      : _categoryIds = categoryIds,
        _images = images,
        _flexiboxData = flexiboxData;

  factory _$SubscriptionItemDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionItemDataImplFromJson(json);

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
  final dynamic? veg;
  @override
  final dynamic? weightUnit;
  @override
  final int? storeSetQuantity;
  @override
  final int? price;
  @override
  final int? discountPrice;
  @override
  final int? storeSetPrice;
  @override
  final dynamic storeSetDiscountPrice;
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
  final VariationMetaData? variation;

  @override
  String toString() {
    return 'SubscriptionItemData(name: $name, categoryIds: $categoryIds, images: $images, type: $type, veg: $veg, weightUnit: $weightUnit, storeSetQuantity: $storeSetQuantity, price: $price, discountPrice: $discountPrice, storeSetPrice: $storeSetPrice, storeSetDiscountPrice: $storeSetDiscountPrice, flexiboxData: $flexiboxData, variation: $variation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionItemDataImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._categoryIds, _categoryIds) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other.veg, veg) &&
            const DeepCollectionEquality()
                .equals(other.weightUnit, weightUnit) &&
            (identical(other.storeSetQuantity, storeSetQuantity) ||
                other.storeSetQuantity == storeSetQuantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.discountPrice, discountPrice) ||
                other.discountPrice == discountPrice) &&
            (identical(other.storeSetPrice, storeSetPrice) ||
                other.storeSetPrice == storeSetPrice) &&
            const DeepCollectionEquality()
                .equals(other.storeSetDiscountPrice, storeSetDiscountPrice) &&
            const DeepCollectionEquality()
                .equals(other._flexiboxData, _flexiboxData) &&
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
      const DeepCollectionEquality().hash(veg),
      const DeepCollectionEquality().hash(weightUnit),
      storeSetQuantity,
      price,
      discountPrice,
      storeSetPrice,
      const DeepCollectionEquality().hash(storeSetDiscountPrice),
      const DeepCollectionEquality().hash(_flexiboxData),
      variation);

  /// Create a copy of SubscriptionItemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionItemDataImplCopyWith<_$SubscriptionItemDataImpl>
      get copyWith =>
          __$$SubscriptionItemDataImplCopyWithImpl<_$SubscriptionItemDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionItemDataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionItemData implements SubscriptionItemData {
  const factory _SubscriptionItemData(
      {required final String name,
      required final List<String> categoryIds,
      required final List<String> images,
      required final String type,
      final dynamic? veg,
      final dynamic? weightUnit,
      final int? storeSetQuantity,
      final int? price,
      final int? discountPrice,
      final int? storeSetPrice,
      final dynamic storeSetDiscountPrice,
      final List<FlexiboxData>? flexiboxData,
      final VariationMetaData? variation}) = _$SubscriptionItemDataImpl;

  factory _SubscriptionItemData.fromJson(Map<String, dynamic> json) =
      _$SubscriptionItemDataImpl.fromJson;

  @override
  String get name;
  @override
  List<String> get categoryIds;
  @override
  List<String> get images;
  @override
  String get type;
  @override
  dynamic? get veg;
  @override
  dynamic? get weightUnit;
  @override
  int? get storeSetQuantity;
  @override
  int? get price;
  @override
  int? get discountPrice;
  @override
  int? get storeSetPrice;
  @override
  dynamic get storeSetDiscountPrice;
  @override
  List<FlexiboxData>? get flexiboxData;
  @override
  VariationMetaData? get variation;

  /// Create a copy of SubscriptionItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionItemDataImplCopyWith<_$SubscriptionItemDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

FlexiboxData _$FlexiboxDataFromJson(Map<String, dynamic> json) {
  return _FlexiboxData.fromJson(json);
}

/// @nodoc
mixin _$FlexiboxData {
  String get productId => throw _privateConstructorUsedError;
  String? get variationId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  List<String> get image => throw _privateConstructorUsedError;
  num? get productQuantity => throw _privateConstructorUsedError;
  Variationdata? get variation => throw _privateConstructorUsedError;

  /// Serializes this FlexiboxData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FlexiboxData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FlexiboxDataCopyWith<FlexiboxData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FlexiboxDataCopyWith<$Res> {
  factory $FlexiboxDataCopyWith(
          FlexiboxData value, $Res Function(FlexiboxData) then) =
      _$FlexiboxDataCopyWithImpl<$Res, FlexiboxData>;
  @useResult
  $Res call(
      {String productId,
      String? variationId,
      String productName,
      List<String> image,
      num? productQuantity,
      Variationdata? variation});

  $VariationdataCopyWith<$Res>? get variation;
}

/// @nodoc
class _$FlexiboxDataCopyWithImpl<$Res, $Val extends FlexiboxData>
    implements $FlexiboxDataCopyWith<$Res> {
  _$FlexiboxDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FlexiboxData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? variationId = freezed,
    Object? productName = null,
    Object? image = null,
    Object? productQuantity = freezed,
    Object? variation = freezed,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      variationId: freezed == variationId
          ? _value.variationId
          : variationId // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as List<String>,
      productQuantity: freezed == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as num?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as Variationdata?,
    ) as $Val);
  }

  /// Create a copy of FlexiboxData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VariationdataCopyWith<$Res>? get variation {
    if (_value.variation == null) {
      return null;
    }

    return $VariationdataCopyWith<$Res>(_value.variation!, (value) {
      return _then(_value.copyWith(variation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FlexiboxDataImplCopyWith<$Res>
    implements $FlexiboxDataCopyWith<$Res> {
  factory _$$FlexiboxDataImplCopyWith(
          _$FlexiboxDataImpl value, $Res Function(_$FlexiboxDataImpl) then) =
      __$$FlexiboxDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String productId,
      String? variationId,
      String productName,
      List<String> image,
      num? productQuantity,
      Variationdata? variation});

  @override
  $VariationdataCopyWith<$Res>? get variation;
}

/// @nodoc
class __$$FlexiboxDataImplCopyWithImpl<$Res>
    extends _$FlexiboxDataCopyWithImpl<$Res, _$FlexiboxDataImpl>
    implements _$$FlexiboxDataImplCopyWith<$Res> {
  __$$FlexiboxDataImplCopyWithImpl(
      _$FlexiboxDataImpl _value, $Res Function(_$FlexiboxDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of FlexiboxData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? variationId = freezed,
    Object? productName = null,
    Object? image = null,
    Object? productQuantity = freezed,
    Object? variation = freezed,
  }) {
    return _then(_$FlexiboxDataImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      variationId: freezed == variationId
          ? _value.variationId
          : variationId // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value._image
          : image // ignore: cast_nullable_to_non_nullable
              as List<String>,
      productQuantity: freezed == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as num?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as Variationdata?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FlexiboxDataImpl implements _FlexiboxData {
  const _$FlexiboxDataImpl(
      {required this.productId,
      this.variationId,
      required this.productName,
      required final List<String> image,
      this.productQuantity,
      this.variation})
      : _image = image;

  factory _$FlexiboxDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$FlexiboxDataImplFromJson(json);

  @override
  final String productId;
  @override
  final String? variationId;
  @override
  final String productName;
  final List<String> _image;
  @override
  List<String> get image {
    if (_image is EqualUnmodifiableListView) return _image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_image);
  }

  @override
  final num? productQuantity;
  @override
  final Variationdata? variation;

  @override
  String toString() {
    return 'FlexiboxData(productId: $productId, variationId: $variationId, productName: $productName, image: $image, productQuantity: $productQuantity, variation: $variation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FlexiboxDataImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.variationId, variationId) ||
                other.variationId == variationId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            const DeepCollectionEquality().equals(other._image, _image) &&
            (identical(other.productQuantity, productQuantity) ||
                other.productQuantity == productQuantity) &&
            (identical(other.variation, variation) ||
                other.variation == variation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      productId,
      variationId,
      productName,
      const DeepCollectionEquality().hash(_image),
      productQuantity,
      variation);

  /// Create a copy of FlexiboxData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FlexiboxDataImplCopyWith<_$FlexiboxDataImpl> get copyWith =>
      __$$FlexiboxDataImplCopyWithImpl<_$FlexiboxDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FlexiboxDataImplToJson(
      this,
    );
  }
}

abstract class _FlexiboxData implements FlexiboxData {
  const factory _FlexiboxData(
      {required final String productId,
      final String? variationId,
      required final String productName,
      required final List<String> image,
      final num? productQuantity,
      final Variationdata? variation}) = _$FlexiboxDataImpl;

  factory _FlexiboxData.fromJson(Map<String, dynamic> json) =
      _$FlexiboxDataImpl.fromJson;

  @override
  String get productId;
  @override
  String? get variationId;
  @override
  String get productName;
  @override
  List<String> get image;
  @override
  num? get productQuantity;
  @override
  Variationdata? get variation;

  /// Create a copy of FlexiboxData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FlexiboxDataImplCopyWith<_$FlexiboxDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Variationdata _$VariationdataFromJson(Map<String, dynamic> json) {
  return _Variationdata.fromJson(json);
}

/// @nodoc
mixin _$Variationdata {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<String>? get image => throw _privateConstructorUsedError;

  /// Serializes this Variationdata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Variationdata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VariationdataCopyWith<Variationdata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VariationdataCopyWith<$Res> {
  factory $VariationdataCopyWith(
          Variationdata value, $Res Function(Variationdata) then) =
      _$VariationdataCopyWithImpl<$Res, Variationdata>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id, String name, List<String>? image});
}

/// @nodoc
class _$VariationdataCopyWithImpl<$Res, $Val extends Variationdata>
    implements $VariationdataCopyWith<$Res> {
  _$VariationdataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Variationdata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? image = freezed,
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
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VariationdataImplCopyWith<$Res>
    implements $VariationdataCopyWith<$Res> {
  factory _$$VariationdataImplCopyWith(
          _$VariationdataImpl value, $Res Function(_$VariationdataImpl) then) =
      __$$VariationdataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id, String name, List<String>? image});
}

/// @nodoc
class __$$VariationdataImplCopyWithImpl<$Res>
    extends _$VariationdataCopyWithImpl<$Res, _$VariationdataImpl>
    implements _$$VariationdataImplCopyWith<$Res> {
  __$$VariationdataImplCopyWithImpl(
      _$VariationdataImpl _value, $Res Function(_$VariationdataImpl) _then)
      : super(_value, _then);

  /// Create a copy of Variationdata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? image = freezed,
  }) {
    return _then(_$VariationdataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      image: freezed == image
          ? _value._image
          : image // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VariationdataImpl implements _Variationdata {
  const _$VariationdataImpl(
      {@JsonKey(name: '_id') required this.id,
      required this.name,
      final List<String>? image})
      : _image = image;

  factory _$VariationdataImpl.fromJson(Map<String, dynamic> json) =>
      _$$VariationdataImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String name;
  final List<String>? _image;
  @override
  List<String>? get image {
    final value = _image;
    if (value == null) return null;
    if (_image is EqualUnmodifiableListView) return _image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Variationdata(id: $id, name: $name, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VariationdataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._image, _image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, const DeepCollectionEquality().hash(_image));

  /// Create a copy of Variationdata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VariationdataImplCopyWith<_$VariationdataImpl> get copyWith =>
      __$$VariationdataImplCopyWithImpl<_$VariationdataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VariationdataImplToJson(
      this,
    );
  }
}

abstract class _Variationdata implements Variationdata {
  const factory _Variationdata(
      {@JsonKey(name: '_id') required final String id,
      required final String name,
      final List<String>? image}) = _$VariationdataImpl;

  factory _Variationdata.fromJson(Map<String, dynamic> json) =
      _$VariationdataImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get name;
  @override
  List<String>? get image;

  /// Create a copy of Variationdata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VariationdataImplCopyWith<_$VariationdataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
