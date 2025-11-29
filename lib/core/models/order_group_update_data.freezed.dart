// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_group_update_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderGroupUpdateData _$OrderGroupUpdateDataFromJson(Map<String, dynamic> json) {
  return _OrderGroupUpdateData.fromJson(json);
}

/// @nodoc
mixin _$OrderGroupUpdateData {
  String get customerId => throw _privateConstructorUsedError;
  List<OrderUpdateData> get orders => throw _privateConstructorUsedError;
  bool? get cashCollected => throw _privateConstructorUsedError;
  bool? get walletUsed => throw _privateConstructorUsedError;

  /// Serializes this OrderGroupUpdateData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderGroupUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderGroupUpdateDataCopyWith<OrderGroupUpdateData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderGroupUpdateDataCopyWith<$Res> {
  factory $OrderGroupUpdateDataCopyWith(OrderGroupUpdateData value,
          $Res Function(OrderGroupUpdateData) then) =
      _$OrderGroupUpdateDataCopyWithImpl<$Res, OrderGroupUpdateData>;
  @useResult
  $Res call(
      {String customerId,
      List<OrderUpdateData> orders,
      bool? cashCollected,
      bool? walletUsed});
}

/// @nodoc
class _$OrderGroupUpdateDataCopyWithImpl<$Res,
        $Val extends OrderGroupUpdateData>
    implements $OrderGroupUpdateDataCopyWith<$Res> {
  _$OrderGroupUpdateDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderGroupUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? orders = null,
    Object? cashCollected = freezed,
    Object? walletUsed = freezed,
  }) {
    return _then(_value.copyWith(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<OrderUpdateData>,
      cashCollected: freezed == cashCollected
          ? _value.cashCollected
          : cashCollected // ignore: cast_nullable_to_non_nullable
              as bool?,
      walletUsed: freezed == walletUsed
          ? _value.walletUsed
          : walletUsed // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderGroupUpdateDataImplCopyWith<$Res>
    implements $OrderGroupUpdateDataCopyWith<$Res> {
  factory _$$OrderGroupUpdateDataImplCopyWith(_$OrderGroupUpdateDataImpl value,
          $Res Function(_$OrderGroupUpdateDataImpl) then) =
      __$$OrderGroupUpdateDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String customerId,
      List<OrderUpdateData> orders,
      bool? cashCollected,
      bool? walletUsed});
}

/// @nodoc
class __$$OrderGroupUpdateDataImplCopyWithImpl<$Res>
    extends _$OrderGroupUpdateDataCopyWithImpl<$Res, _$OrderGroupUpdateDataImpl>
    implements _$$OrderGroupUpdateDataImplCopyWith<$Res> {
  __$$OrderGroupUpdateDataImplCopyWithImpl(_$OrderGroupUpdateDataImpl _value,
      $Res Function(_$OrderGroupUpdateDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderGroupUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? orders = null,
    Object? cashCollected = freezed,
    Object? walletUsed = freezed,
  }) {
    return _then(_$OrderGroupUpdateDataImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<OrderUpdateData>,
      cashCollected: freezed == cashCollected
          ? _value.cashCollected
          : cashCollected // ignore: cast_nullable_to_non_nullable
              as bool?,
      walletUsed: freezed == walletUsed
          ? _value.walletUsed
          : walletUsed // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderGroupUpdateDataImpl implements _OrderGroupUpdateData {
  const _$OrderGroupUpdateDataImpl(
      {required this.customerId,
      required final List<OrderUpdateData> orders,
      this.cashCollected,
      this.walletUsed})
      : _orders = orders;

  factory _$OrderGroupUpdateDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderGroupUpdateDataImplFromJson(json);

  @override
  final String customerId;
  final List<OrderUpdateData> _orders;
  @override
  List<OrderUpdateData> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  @override
  final bool? cashCollected;
  @override
  final bool? walletUsed;

  @override
  String toString() {
    return 'OrderGroupUpdateData(customerId: $customerId, orders: $orders, cashCollected: $cashCollected, walletUsed: $walletUsed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderGroupUpdateDataImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            (identical(other.cashCollected, cashCollected) ||
                other.cashCollected == cashCollected) &&
            (identical(other.walletUsed, walletUsed) ||
                other.walletUsed == walletUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, customerId,
      const DeepCollectionEquality().hash(_orders), cashCollected, walletUsed);

  /// Create a copy of OrderGroupUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderGroupUpdateDataImplCopyWith<_$OrderGroupUpdateDataImpl>
      get copyWith =>
          __$$OrderGroupUpdateDataImplCopyWithImpl<_$OrderGroupUpdateDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderGroupUpdateDataImplToJson(
      this,
    );
  }
}

abstract class _OrderGroupUpdateData implements OrderGroupUpdateData {
  const factory _OrderGroupUpdateData(
      {required final String customerId,
      required final List<OrderUpdateData> orders,
      final bool? cashCollected,
      final bool? walletUsed}) = _$OrderGroupUpdateDataImpl;

  factory _OrderGroupUpdateData.fromJson(Map<String, dynamic> json) =
      _$OrderGroupUpdateDataImpl.fromJson;

  @override
  String get customerId;
  @override
  List<OrderUpdateData> get orders;
  @override
  bool? get cashCollected;
  @override
  bool? get walletUsed;

  /// Create a copy of OrderGroupUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderGroupUpdateDataImplCopyWith<_$OrderGroupUpdateDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
