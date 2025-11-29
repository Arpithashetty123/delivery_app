// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_customer_order_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionCustomerOrderData _$SubscriptionCustomerOrderDataFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionCustomerOrderData.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionCustomerOrderData {
  String get orderId => throw _privateConstructorUsedError;
  String get number => throw _privateConstructorUsedError;
  String get subscriptionNumber => throw _privateConstructorUsedError;
  num get orderAmount => throw _privateConstructorUsedError;
  num get productQuantity => throw _privateConstructorUsedError;
  List<FlexiboxData>? get flexiboxData => throw _privateConstructorUsedError;
  SubscriptionCustomerOrderProductDetails get productDetails =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionCustomerOrderData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionCustomerOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCustomerOrderDataCopyWith<SubscriptionCustomerOrderData>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCustomerOrderDataCopyWith<$Res> {
  factory $SubscriptionCustomerOrderDataCopyWith(
          SubscriptionCustomerOrderData value,
          $Res Function(SubscriptionCustomerOrderData) then) =
      _$SubscriptionCustomerOrderDataCopyWithImpl<$Res,
          SubscriptionCustomerOrderData>;
  @useResult
  $Res call(
      {String orderId,
      String number,
      String subscriptionNumber,
      num orderAmount,
      num productQuantity,
      List<FlexiboxData>? flexiboxData,
      SubscriptionCustomerOrderProductDetails productDetails});

  $SubscriptionCustomerOrderProductDetailsCopyWith<$Res> get productDetails;
}

/// @nodoc
class _$SubscriptionCustomerOrderDataCopyWithImpl<$Res,
        $Val extends SubscriptionCustomerOrderData>
    implements $SubscriptionCustomerOrderDataCopyWith<$Res> {
  _$SubscriptionCustomerOrderDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionCustomerOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? number = null,
    Object? subscriptionNumber = null,
    Object? orderAmount = null,
    Object? productQuantity = null,
    Object? flexiboxData = freezed,
    Object? productDetails = null,
  }) {
    return _then(_value.copyWith(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionNumber: null == subscriptionNumber
          ? _value.subscriptionNumber
          : subscriptionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      orderAmount: null == orderAmount
          ? _value.orderAmount
          : orderAmount // ignore: cast_nullable_to_non_nullable
              as num,
      productQuantity: null == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as num,
      flexiboxData: freezed == flexiboxData
          ? _value.flexiboxData
          : flexiboxData // ignore: cast_nullable_to_non_nullable
              as List<FlexiboxData>?,
      productDetails: null == productDetails
          ? _value.productDetails
          : productDetails // ignore: cast_nullable_to_non_nullable
              as SubscriptionCustomerOrderProductDetails,
    ) as $Val);
  }

  /// Create a copy of SubscriptionCustomerOrderData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionCustomerOrderProductDetailsCopyWith<$Res> get productDetails {
    return $SubscriptionCustomerOrderProductDetailsCopyWith<$Res>(
        _value.productDetails, (value) {
      return _then(_value.copyWith(productDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionCustomerOrderDataImplCopyWith<$Res>
    implements $SubscriptionCustomerOrderDataCopyWith<$Res> {
  factory _$$SubscriptionCustomerOrderDataImplCopyWith(
          _$SubscriptionCustomerOrderDataImpl value,
          $Res Function(_$SubscriptionCustomerOrderDataImpl) then) =
      __$$SubscriptionCustomerOrderDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String orderId,
      String number,
      String subscriptionNumber,
      num orderAmount,
      num productQuantity,
      List<FlexiboxData>? flexiboxData,
      SubscriptionCustomerOrderProductDetails productDetails});

  @override
  $SubscriptionCustomerOrderProductDetailsCopyWith<$Res> get productDetails;
}

/// @nodoc
class __$$SubscriptionCustomerOrderDataImplCopyWithImpl<$Res>
    extends _$SubscriptionCustomerOrderDataCopyWithImpl<$Res,
        _$SubscriptionCustomerOrderDataImpl>
    implements _$$SubscriptionCustomerOrderDataImplCopyWith<$Res> {
  __$$SubscriptionCustomerOrderDataImplCopyWithImpl(
      _$SubscriptionCustomerOrderDataImpl _value,
      $Res Function(_$SubscriptionCustomerOrderDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionCustomerOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? number = null,
    Object? subscriptionNumber = null,
    Object? orderAmount = null,
    Object? productQuantity = null,
    Object? flexiboxData = freezed,
    Object? productDetails = null,
  }) {
    return _then(_$SubscriptionCustomerOrderDataImpl(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionNumber: null == subscriptionNumber
          ? _value.subscriptionNumber
          : subscriptionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      orderAmount: null == orderAmount
          ? _value.orderAmount
          : orderAmount // ignore: cast_nullable_to_non_nullable
              as num,
      productQuantity: null == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as num,
      flexiboxData: freezed == flexiboxData
          ? _value._flexiboxData
          : flexiboxData // ignore: cast_nullable_to_non_nullable
              as List<FlexiboxData>?,
      productDetails: null == productDetails
          ? _value.productDetails
          : productDetails // ignore: cast_nullable_to_non_nullable
              as SubscriptionCustomerOrderProductDetails,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionCustomerOrderDataImpl
    implements _SubscriptionCustomerOrderData {
  const _$SubscriptionCustomerOrderDataImpl(
      {required this.orderId,
      required this.number,
      required this.subscriptionNumber,
      required this.orderAmount,
      required this.productQuantity,
      final List<FlexiboxData>? flexiboxData,
      required this.productDetails})
      : _flexiboxData = flexiboxData;

  factory _$SubscriptionCustomerOrderDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SubscriptionCustomerOrderDataImplFromJson(json);

  @override
  final String orderId;
  @override
  final String number;
  @override
  final String subscriptionNumber;
  @override
  final num orderAmount;
  @override
  final num productQuantity;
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
  final SubscriptionCustomerOrderProductDetails productDetails;

  @override
  String toString() {
    return 'SubscriptionCustomerOrderData(orderId: $orderId, number: $number, subscriptionNumber: $subscriptionNumber, orderAmount: $orderAmount, productQuantity: $productQuantity, flexiboxData: $flexiboxData, productDetails: $productDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionCustomerOrderDataImpl &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.subscriptionNumber, subscriptionNumber) ||
                other.subscriptionNumber == subscriptionNumber) &&
            (identical(other.orderAmount, orderAmount) ||
                other.orderAmount == orderAmount) &&
            (identical(other.productQuantity, productQuantity) ||
                other.productQuantity == productQuantity) &&
            const DeepCollectionEquality()
                .equals(other._flexiboxData, _flexiboxData) &&
            (identical(other.productDetails, productDetails) ||
                other.productDetails == productDetails));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      orderId,
      number,
      subscriptionNumber,
      orderAmount,
      productQuantity,
      const DeepCollectionEquality().hash(_flexiboxData),
      productDetails);

  /// Create a copy of SubscriptionCustomerOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionCustomerOrderDataImplCopyWith<
          _$SubscriptionCustomerOrderDataImpl>
      get copyWith => __$$SubscriptionCustomerOrderDataImplCopyWithImpl<
          _$SubscriptionCustomerOrderDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionCustomerOrderDataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionCustomerOrderData
    implements SubscriptionCustomerOrderData {
  const factory _SubscriptionCustomerOrderData(
      {required final String orderId,
      required final String number,
      required final String subscriptionNumber,
      required final num orderAmount,
      required final num productQuantity,
      final List<FlexiboxData>? flexiboxData,
      required final SubscriptionCustomerOrderProductDetails
          productDetails}) = _$SubscriptionCustomerOrderDataImpl;

  factory _SubscriptionCustomerOrderData.fromJson(Map<String, dynamic> json) =
      _$SubscriptionCustomerOrderDataImpl.fromJson;

  @override
  String get orderId;
  @override
  String get number;
  @override
  String get subscriptionNumber;
  @override
  num get orderAmount;
  @override
  num get productQuantity;
  @override
  List<FlexiboxData>? get flexiboxData;
  @override
  SubscriptionCustomerOrderProductDetails get productDetails;

  /// Create a copy of SubscriptionCustomerOrderData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionCustomerOrderDataImplCopyWith<
          _$SubscriptionCustomerOrderDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
