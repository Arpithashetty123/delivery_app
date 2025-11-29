// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_customer_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionCustomerData _$SubscriptionCustomerDataFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionCustomerData.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionCustomerData {
  num get totalProductQuantity => throw _privateConstructorUsedError;
  List<SubscriptionCustomerOrderData> get orders =>
      throw _privateConstructorUsedError;
  CustomerData get customerData => throw _privateConstructorUsedError;
  SubscriptionCustomerAddress get customerAddress =>
      throw _privateConstructorUsedError;
  num get subscriptionDeliveryPriorityIndex =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionCustomerData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCustomerDataCopyWith<SubscriptionCustomerData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCustomerDataCopyWith<$Res> {
  factory $SubscriptionCustomerDataCopyWith(SubscriptionCustomerData value,
          $Res Function(SubscriptionCustomerData) then) =
      _$SubscriptionCustomerDataCopyWithImpl<$Res, SubscriptionCustomerData>;
  @useResult
  $Res call(
      {num totalProductQuantity,
      List<SubscriptionCustomerOrderData> orders,
      CustomerData customerData,
      SubscriptionCustomerAddress customerAddress,
      num subscriptionDeliveryPriorityIndex});

  $CustomerDataCopyWith<$Res> get customerData;
  $SubscriptionCustomerAddressCopyWith<$Res> get customerAddress;
}

/// @nodoc
class _$SubscriptionCustomerDataCopyWithImpl<$Res,
        $Val extends SubscriptionCustomerData>
    implements $SubscriptionCustomerDataCopyWith<$Res> {
  _$SubscriptionCustomerDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalProductQuantity = null,
    Object? orders = null,
    Object? customerData = null,
    Object? customerAddress = null,
    Object? subscriptionDeliveryPriorityIndex = null,
  }) {
    return _then(_value.copyWith(
      totalProductQuantity: null == totalProductQuantity
          ? _value.totalProductQuantity
          : totalProductQuantity // ignore: cast_nullable_to_non_nullable
              as num,
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionCustomerOrderData>,
      customerData: null == customerData
          ? _value.customerData
          : customerData // ignore: cast_nullable_to_non_nullable
              as CustomerData,
      customerAddress: null == customerAddress
          ? _value.customerAddress
          : customerAddress // ignore: cast_nullable_to_non_nullable
              as SubscriptionCustomerAddress,
      subscriptionDeliveryPriorityIndex: null ==
              subscriptionDeliveryPriorityIndex
          ? _value.subscriptionDeliveryPriorityIndex
          : subscriptionDeliveryPriorityIndex // ignore: cast_nullable_to_non_nullable
              as num,
    ) as $Val);
  }

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerDataCopyWith<$Res> get customerData {
    return $CustomerDataCopyWith<$Res>(_value.customerData, (value) {
      return _then(_value.copyWith(customerData: value) as $Val);
    });
  }

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionCustomerAddressCopyWith<$Res> get customerAddress {
    return $SubscriptionCustomerAddressCopyWith<$Res>(_value.customerAddress,
        (value) {
      return _then(_value.copyWith(customerAddress: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionCustomerDataImplCopyWith<$Res>
    implements $SubscriptionCustomerDataCopyWith<$Res> {
  factory _$$SubscriptionCustomerDataImplCopyWith(
          _$SubscriptionCustomerDataImpl value,
          $Res Function(_$SubscriptionCustomerDataImpl) then) =
      __$$SubscriptionCustomerDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {num totalProductQuantity,
      List<SubscriptionCustomerOrderData> orders,
      CustomerData customerData,
      SubscriptionCustomerAddress customerAddress,
      num subscriptionDeliveryPriorityIndex});

  @override
  $CustomerDataCopyWith<$Res> get customerData;
  @override
  $SubscriptionCustomerAddressCopyWith<$Res> get customerAddress;
}

/// @nodoc
class __$$SubscriptionCustomerDataImplCopyWithImpl<$Res>
    extends _$SubscriptionCustomerDataCopyWithImpl<$Res,
        _$SubscriptionCustomerDataImpl>
    implements _$$SubscriptionCustomerDataImplCopyWith<$Res> {
  __$$SubscriptionCustomerDataImplCopyWithImpl(
      _$SubscriptionCustomerDataImpl _value,
      $Res Function(_$SubscriptionCustomerDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalProductQuantity = null,
    Object? orders = null,
    Object? customerData = null,
    Object? customerAddress = null,
    Object? subscriptionDeliveryPriorityIndex = null,
  }) {
    return _then(_$SubscriptionCustomerDataImpl(
      totalProductQuantity: null == totalProductQuantity
          ? _value.totalProductQuantity
          : totalProductQuantity // ignore: cast_nullable_to_non_nullable
              as num,
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionCustomerOrderData>,
      customerData: null == customerData
          ? _value.customerData
          : customerData // ignore: cast_nullable_to_non_nullable
              as CustomerData,
      customerAddress: null == customerAddress
          ? _value.customerAddress
          : customerAddress // ignore: cast_nullable_to_non_nullable
              as SubscriptionCustomerAddress,
      subscriptionDeliveryPriorityIndex: null ==
              subscriptionDeliveryPriorityIndex
          ? _value.subscriptionDeliveryPriorityIndex
          : subscriptionDeliveryPriorityIndex // ignore: cast_nullable_to_non_nullable
              as num,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionCustomerDataImpl implements _SubscriptionCustomerData {
  const _$SubscriptionCustomerDataImpl(
      {required this.totalProductQuantity,
      required final List<SubscriptionCustomerOrderData> orders,
      required this.customerData,
      required this.customerAddress,
      required this.subscriptionDeliveryPriorityIndex})
      : _orders = orders;

  factory _$SubscriptionCustomerDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionCustomerDataImplFromJson(json);

  @override
  final num totalProductQuantity;
  final List<SubscriptionCustomerOrderData> _orders;
  @override
  List<SubscriptionCustomerOrderData> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  @override
  final CustomerData customerData;
  @override
  final SubscriptionCustomerAddress customerAddress;
  @override
  final num subscriptionDeliveryPriorityIndex;

  @override
  String toString() {
    return 'SubscriptionCustomerData(totalProductQuantity: $totalProductQuantity, orders: $orders, customerData: $customerData, customerAddress: $customerAddress, subscriptionDeliveryPriorityIndex: $subscriptionDeliveryPriorityIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionCustomerDataImpl &&
            (identical(other.totalProductQuantity, totalProductQuantity) ||
                other.totalProductQuantity == totalProductQuantity) &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            (identical(other.customerData, customerData) ||
                other.customerData == customerData) &&
            (identical(other.customerAddress, customerAddress) ||
                other.customerAddress == customerAddress) &&
            (identical(other.subscriptionDeliveryPriorityIndex,
                    subscriptionDeliveryPriorityIndex) ||
                other.subscriptionDeliveryPriorityIndex ==
                    subscriptionDeliveryPriorityIndex));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalProductQuantity,
      const DeepCollectionEquality().hash(_orders),
      customerData,
      customerAddress,
      subscriptionDeliveryPriorityIndex);

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionCustomerDataImplCopyWith<_$SubscriptionCustomerDataImpl>
      get copyWith => __$$SubscriptionCustomerDataImplCopyWithImpl<
          _$SubscriptionCustomerDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionCustomerDataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionCustomerData implements SubscriptionCustomerData {
  const factory _SubscriptionCustomerData(
          {required final num totalProductQuantity,
          required final List<SubscriptionCustomerOrderData> orders,
          required final CustomerData customerData,
          required final SubscriptionCustomerAddress customerAddress,
          required final num subscriptionDeliveryPriorityIndex}) =
      _$SubscriptionCustomerDataImpl;

  factory _SubscriptionCustomerData.fromJson(Map<String, dynamic> json) =
      _$SubscriptionCustomerDataImpl.fromJson;

  @override
  num get totalProductQuantity;
  @override
  List<SubscriptionCustomerOrderData> get orders;
  @override
  CustomerData get customerData;
  @override
  SubscriptionCustomerAddress get customerAddress;
  @override
  num get subscriptionDeliveryPriorityIndex;

  /// Create a copy of SubscriptionCustomerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionCustomerDataImplCopyWith<_$SubscriptionCustomerDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
