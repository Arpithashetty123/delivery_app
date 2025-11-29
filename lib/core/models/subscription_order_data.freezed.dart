// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_order_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionOrderData _$SubscriptionOrderDataFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionOrderData.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionOrderData {
  String get customerId => throw _privateConstructorUsedError;
  bool get subscription => throw _privateConstructorUsedError;
  List<SubscriptionOrderMetadata> get orders =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionOrderData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionOrderDataCopyWith<SubscriptionOrderData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionOrderDataCopyWith<$Res> {
  factory $SubscriptionOrderDataCopyWith(SubscriptionOrderData value,
          $Res Function(SubscriptionOrderData) then) =
      _$SubscriptionOrderDataCopyWithImpl<$Res, SubscriptionOrderData>;
  @useResult
  $Res call(
      {String customerId,
      bool subscription,
      List<SubscriptionOrderMetadata> orders});
}

/// @nodoc
class _$SubscriptionOrderDataCopyWithImpl<$Res,
        $Val extends SubscriptionOrderData>
    implements $SubscriptionOrderDataCopyWith<$Res> {
  _$SubscriptionOrderDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? subscription = null,
    Object? orders = null,
  }) {
    return _then(_value.copyWith(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      subscription: null == subscription
          ? _value.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as bool,
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrderMetadata>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionOrderDataImplCopyWith<$Res>
    implements $SubscriptionOrderDataCopyWith<$Res> {
  factory _$$SubscriptionOrderDataImplCopyWith(
          _$SubscriptionOrderDataImpl value,
          $Res Function(_$SubscriptionOrderDataImpl) then) =
      __$$SubscriptionOrderDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String customerId,
      bool subscription,
      List<SubscriptionOrderMetadata> orders});
}

/// @nodoc
class __$$SubscriptionOrderDataImplCopyWithImpl<$Res>
    extends _$SubscriptionOrderDataCopyWithImpl<$Res,
        _$SubscriptionOrderDataImpl>
    implements _$$SubscriptionOrderDataImplCopyWith<$Res> {
  __$$SubscriptionOrderDataImplCopyWithImpl(_$SubscriptionOrderDataImpl _value,
      $Res Function(_$SubscriptionOrderDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionOrderData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? subscription = null,
    Object? orders = null,
  }) {
    return _then(_$SubscriptionOrderDataImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      subscription: null == subscription
          ? _value.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as bool,
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrderMetadata>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionOrderDataImpl implements _SubscriptionOrderData {
  const _$SubscriptionOrderDataImpl(
      {required this.customerId,
      required this.subscription,
      required final List<SubscriptionOrderMetadata> orders})
      : _orders = orders;

  factory _$SubscriptionOrderDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionOrderDataImplFromJson(json);

  @override
  final String customerId;
  @override
  final bool subscription;
  final List<SubscriptionOrderMetadata> _orders;
  @override
  List<SubscriptionOrderMetadata> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  @override
  String toString() {
    return 'SubscriptionOrderData(customerId: $customerId, subscription: $subscription, orders: $orders)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionOrderDataImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.subscription, subscription) ||
                other.subscription == subscription) &&
            const DeepCollectionEquality().equals(other._orders, _orders));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, customerId, subscription,
      const DeepCollectionEquality().hash(_orders));

  /// Create a copy of SubscriptionOrderData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionOrderDataImplCopyWith<_$SubscriptionOrderDataImpl>
      get copyWith => __$$SubscriptionOrderDataImplCopyWithImpl<
          _$SubscriptionOrderDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionOrderDataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionOrderData implements SubscriptionOrderData {
  const factory _SubscriptionOrderData(
          {required final String customerId,
          required final bool subscription,
          required final List<SubscriptionOrderMetadata> orders}) =
      _$SubscriptionOrderDataImpl;

  factory _SubscriptionOrderData.fromJson(Map<String, dynamic> json) =
      _$SubscriptionOrderDataImpl.fromJson;

  @override
  String get customerId;
  @override
  bool get subscription;
  @override
  List<SubscriptionOrderMetadata> get orders;

  /// Create a copy of SubscriptionOrderData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionOrderDataImplCopyWith<_$SubscriptionOrderDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
