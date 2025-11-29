// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_order_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompleteOrderRequest _$CompleteOrderRequestFromJson(Map<String, dynamic> json) {
  return _CompleteOrderRequest.fromJson(json);
}

/// @nodoc
mixin _$CompleteOrderRequest {
  String get orderId => throw _privateConstructorUsedError;
  String get storeId => throw _privateConstructorUsedError;
  String get partnerId => throw _privateConstructorUsedError;
  String get deliveryId => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String get paymentType => throw _privateConstructorUsedError;

  /// Serializes this CompleteOrderRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CompleteOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompleteOrderRequestCopyWith<CompleteOrderRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteOrderRequestCopyWith<$Res> {
  factory $CompleteOrderRequestCopyWith(CompleteOrderRequest value,
          $Res Function(CompleteOrderRequest) then) =
      _$CompleteOrderRequestCopyWithImpl<$Res, CompleteOrderRequest>;
  @useResult
  $Res call(
      {String orderId,
      String storeId,
      String partnerId,
      String deliveryId,
      String customerId,
      String paymentType});
}

/// @nodoc
class _$CompleteOrderRequestCopyWithImpl<$Res,
        $Val extends CompleteOrderRequest>
    implements $CompleteOrderRequestCopyWith<$Res> {
  _$CompleteOrderRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CompleteOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? storeId = null,
    Object? partnerId = null,
    Object? deliveryId = null,
    Object? customerId = null,
    Object? paymentType = null,
  }) {
    return _then(_value.copyWith(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      partnerId: null == partnerId
          ? _value.partnerId
          : partnerId // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: null == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentType: null == paymentType
          ? _value.paymentType
          : paymentType // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompleteOrderRequestImplCopyWith<$Res>
    implements $CompleteOrderRequestCopyWith<$Res> {
  factory _$$CompleteOrderRequestImplCopyWith(_$CompleteOrderRequestImpl value,
          $Res Function(_$CompleteOrderRequestImpl) then) =
      __$$CompleteOrderRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String orderId,
      String storeId,
      String partnerId,
      String deliveryId,
      String customerId,
      String paymentType});
}

/// @nodoc
class __$$CompleteOrderRequestImplCopyWithImpl<$Res>
    extends _$CompleteOrderRequestCopyWithImpl<$Res, _$CompleteOrderRequestImpl>
    implements _$$CompleteOrderRequestImplCopyWith<$Res> {
  __$$CompleteOrderRequestImplCopyWithImpl(_$CompleteOrderRequestImpl _value,
      $Res Function(_$CompleteOrderRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CompleteOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? storeId = null,
    Object? partnerId = null,
    Object? deliveryId = null,
    Object? customerId = null,
    Object? paymentType = null,
  }) {
    return _then(_$CompleteOrderRequestImpl(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      partnerId: null == partnerId
          ? _value.partnerId
          : partnerId // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: null == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentType: null == paymentType
          ? _value.paymentType
          : paymentType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompleteOrderRequestImpl implements _CompleteOrderRequest {
  const _$CompleteOrderRequestImpl(
      {required this.orderId,
      required this.storeId,
      required this.partnerId,
      required this.deliveryId,
      required this.customerId,
      required this.paymentType});

  factory _$CompleteOrderRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompleteOrderRequestImplFromJson(json);

  @override
  final String orderId;
  @override
  final String storeId;
  @override
  final String partnerId;
  @override
  final String deliveryId;
  @override
  final String customerId;
  @override
  final String paymentType;

  @override
  String toString() {
    return 'CompleteOrderRequest(orderId: $orderId, storeId: $storeId, partnerId: $partnerId, deliveryId: $deliveryId, customerId: $customerId, paymentType: $paymentType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompleteOrderRequestImpl &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.partnerId, partnerId) ||
                other.partnerId == partnerId) &&
            (identical(other.deliveryId, deliveryId) ||
                other.deliveryId == deliveryId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.paymentType, paymentType) ||
                other.paymentType == paymentType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, orderId, storeId, partnerId,
      deliveryId, customerId, paymentType);

  /// Create a copy of CompleteOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompleteOrderRequestImplCopyWith<_$CompleteOrderRequestImpl>
      get copyWith =>
          __$$CompleteOrderRequestImplCopyWithImpl<_$CompleteOrderRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompleteOrderRequestImplToJson(
      this,
    );
  }
}

abstract class _CompleteOrderRequest implements CompleteOrderRequest {
  const factory _CompleteOrderRequest(
      {required final String orderId,
      required final String storeId,
      required final String partnerId,
      required final String deliveryId,
      required final String customerId,
      required final String paymentType}) = _$CompleteOrderRequestImpl;

  factory _CompleteOrderRequest.fromJson(Map<String, dynamic> json) =
      _$CompleteOrderRequestImpl.fromJson;

  @override
  String get orderId;
  @override
  String get storeId;
  @override
  String get partnerId;
  @override
  String get deliveryId;
  @override
  String get customerId;
  @override
  String get paymentType;

  /// Create a copy of CompleteOrderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompleteOrderRequestImplCopyWith<_$CompleteOrderRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
