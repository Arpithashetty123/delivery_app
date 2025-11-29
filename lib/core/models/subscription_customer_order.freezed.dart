// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_customer_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionCustomerOrder _$SubscriptionCustomerOrderFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionCustomerOrder.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionCustomerOrder {
  String get subscriptionNumber => throw _privateConstructorUsedError;
  int get orderAmount => throw _privateConstructorUsedError;
  int get productQuantity => throw _privateConstructorUsedError;
  ProductDetails get productDetails => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionCustomerOrder to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionCustomerOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCustomerOrderCopyWith<SubscriptionCustomerOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCustomerOrderCopyWith<$Res> {
  factory $SubscriptionCustomerOrderCopyWith(SubscriptionCustomerOrder value,
          $Res Function(SubscriptionCustomerOrder) then) =
      _$SubscriptionCustomerOrderCopyWithImpl<$Res, SubscriptionCustomerOrder>;
  @useResult
  $Res call(
      {String subscriptionNumber,
      int orderAmount,
      int productQuantity,
      ProductDetails productDetails});

  $ProductDetailsCopyWith<$Res> get productDetails;
}

/// @nodoc
class _$SubscriptionCustomerOrderCopyWithImpl<$Res,
        $Val extends SubscriptionCustomerOrder>
    implements $SubscriptionCustomerOrderCopyWith<$Res> {
  _$SubscriptionCustomerOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionCustomerOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionNumber = null,
    Object? orderAmount = null,
    Object? productQuantity = null,
    Object? productDetails = null,
  }) {
    return _then(_value.copyWith(
      subscriptionNumber: null == subscriptionNumber
          ? _value.subscriptionNumber
          : subscriptionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      orderAmount: null == orderAmount
          ? _value.orderAmount
          : orderAmount // ignore: cast_nullable_to_non_nullable
              as int,
      productQuantity: null == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      productDetails: null == productDetails
          ? _value.productDetails
          : productDetails // ignore: cast_nullable_to_non_nullable
              as ProductDetails,
    ) as $Val);
  }

  /// Create a copy of SubscriptionCustomerOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProductDetailsCopyWith<$Res> get productDetails {
    return $ProductDetailsCopyWith<$Res>(_value.productDetails, (value) {
      return _then(_value.copyWith(productDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionCustomerOrderImplCopyWith<$Res>
    implements $SubscriptionCustomerOrderCopyWith<$Res> {
  factory _$$SubscriptionCustomerOrderImplCopyWith(
          _$SubscriptionCustomerOrderImpl value,
          $Res Function(_$SubscriptionCustomerOrderImpl) then) =
      __$$SubscriptionCustomerOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String subscriptionNumber,
      int orderAmount,
      int productQuantity,
      ProductDetails productDetails});

  @override
  $ProductDetailsCopyWith<$Res> get productDetails;
}

/// @nodoc
class __$$SubscriptionCustomerOrderImplCopyWithImpl<$Res>
    extends _$SubscriptionCustomerOrderCopyWithImpl<$Res,
        _$SubscriptionCustomerOrderImpl>
    implements _$$SubscriptionCustomerOrderImplCopyWith<$Res> {
  __$$SubscriptionCustomerOrderImplCopyWithImpl(
      _$SubscriptionCustomerOrderImpl _value,
      $Res Function(_$SubscriptionCustomerOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionCustomerOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionNumber = null,
    Object? orderAmount = null,
    Object? productQuantity = null,
    Object? productDetails = null,
  }) {
    return _then(_$SubscriptionCustomerOrderImpl(
      subscriptionNumber: null == subscriptionNumber
          ? _value.subscriptionNumber
          : subscriptionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      orderAmount: null == orderAmount
          ? _value.orderAmount
          : orderAmount // ignore: cast_nullable_to_non_nullable
              as int,
      productQuantity: null == productQuantity
          ? _value.productQuantity
          : productQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      productDetails: null == productDetails
          ? _value.productDetails
          : productDetails // ignore: cast_nullable_to_non_nullable
              as ProductDetails,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionCustomerOrderImpl implements _SubscriptionCustomerOrder {
  const _$SubscriptionCustomerOrderImpl(
      {required this.subscriptionNumber,
      required this.orderAmount,
      required this.productQuantity,
      required this.productDetails});

  factory _$SubscriptionCustomerOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionCustomerOrderImplFromJson(json);

  @override
  final String subscriptionNumber;
  @override
  final int orderAmount;
  @override
  final int productQuantity;
  @override
  final ProductDetails productDetails;

  @override
  String toString() {
    return 'SubscriptionCustomerOrder(subscriptionNumber: $subscriptionNumber, orderAmount: $orderAmount, productQuantity: $productQuantity, productDetails: $productDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionCustomerOrderImpl &&
            (identical(other.subscriptionNumber, subscriptionNumber) ||
                other.subscriptionNumber == subscriptionNumber) &&
            (identical(other.orderAmount, orderAmount) ||
                other.orderAmount == orderAmount) &&
            (identical(other.productQuantity, productQuantity) ||
                other.productQuantity == productQuantity) &&
            (identical(other.productDetails, productDetails) ||
                other.productDetails == productDetails));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, subscriptionNumber, orderAmount,
      productQuantity, productDetails);

  /// Create a copy of SubscriptionCustomerOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionCustomerOrderImplCopyWith<_$SubscriptionCustomerOrderImpl>
      get copyWith => __$$SubscriptionCustomerOrderImplCopyWithImpl<
          _$SubscriptionCustomerOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionCustomerOrderImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionCustomerOrder implements SubscriptionCustomerOrder {
  const factory _SubscriptionCustomerOrder(
          {required final String subscriptionNumber,
          required final int orderAmount,
          required final int productQuantity,
          required final ProductDetails productDetails}) =
      _$SubscriptionCustomerOrderImpl;

  factory _SubscriptionCustomerOrder.fromJson(Map<String, dynamic> json) =
      _$SubscriptionCustomerOrderImpl.fromJson;

  @override
  String get subscriptionNumber;
  @override
  int get orderAmount;
  @override
  int get productQuantity;
  @override
  ProductDetails get productDetails;

  /// Create a copy of SubscriptionCustomerOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionCustomerOrderImplCopyWith<_$SubscriptionCustomerOrderImpl>
      get copyWith => throw _privateConstructorUsedError;
}
