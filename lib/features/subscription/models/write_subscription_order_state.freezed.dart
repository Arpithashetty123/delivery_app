// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'write_subscription_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WriteSubscriptionOrderState {
  SubscriptionOrderData get subscriptionOrderData =>
      throw _privateConstructorUsedError;
  bool get loading => throw _privateConstructorUsedError;
  List<SubscriptionOrderMetadata> get orders =>
      throw _privateConstructorUsedError;
  List<SubscriptionOrderMetadata> get ordersTobeSend =>
      throw _privateConstructorUsedError;

  /// Create a copy of WriteSubscriptionOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WriteSubscriptionOrderStateCopyWith<WriteSubscriptionOrderState>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WriteSubscriptionOrderStateCopyWith<$Res> {
  factory $WriteSubscriptionOrderStateCopyWith(
          WriteSubscriptionOrderState value,
          $Res Function(WriteSubscriptionOrderState) then) =
      _$WriteSubscriptionOrderStateCopyWithImpl<$Res,
          WriteSubscriptionOrderState>;
  @useResult
  $Res call(
      {SubscriptionOrderData subscriptionOrderData,
      bool loading,
      List<SubscriptionOrderMetadata> orders,
      List<SubscriptionOrderMetadata> ordersTobeSend});

  $SubscriptionOrderDataCopyWith<$Res> get subscriptionOrderData;
}

/// @nodoc
class _$WriteSubscriptionOrderStateCopyWithImpl<$Res,
        $Val extends WriteSubscriptionOrderState>
    implements $WriteSubscriptionOrderStateCopyWith<$Res> {
  _$WriteSubscriptionOrderStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WriteSubscriptionOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionOrderData = null,
    Object? loading = null,
    Object? orders = null,
    Object? ordersTobeSend = null,
  }) {
    return _then(_value.copyWith(
      subscriptionOrderData: null == subscriptionOrderData
          ? _value.subscriptionOrderData
          : subscriptionOrderData // ignore: cast_nullable_to_non_nullable
              as SubscriptionOrderData,
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrderMetadata>,
      ordersTobeSend: null == ordersTobeSend
          ? _value.ordersTobeSend
          : ordersTobeSend // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrderMetadata>,
    ) as $Val);
  }

  /// Create a copy of WriteSubscriptionOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionOrderDataCopyWith<$Res> get subscriptionOrderData {
    return $SubscriptionOrderDataCopyWith<$Res>(_value.subscriptionOrderData,
        (value) {
      return _then(_value.copyWith(subscriptionOrderData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WriteSubscriptionOrderStateImplCopyWith<$Res>
    implements $WriteSubscriptionOrderStateCopyWith<$Res> {
  factory _$$WriteSubscriptionOrderStateImplCopyWith(
          _$WriteSubscriptionOrderStateImpl value,
          $Res Function(_$WriteSubscriptionOrderStateImpl) then) =
      __$$WriteSubscriptionOrderStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SubscriptionOrderData subscriptionOrderData,
      bool loading,
      List<SubscriptionOrderMetadata> orders,
      List<SubscriptionOrderMetadata> ordersTobeSend});

  @override
  $SubscriptionOrderDataCopyWith<$Res> get subscriptionOrderData;
}

/// @nodoc
class __$$WriteSubscriptionOrderStateImplCopyWithImpl<$Res>
    extends _$WriteSubscriptionOrderStateCopyWithImpl<$Res,
        _$WriteSubscriptionOrderStateImpl>
    implements _$$WriteSubscriptionOrderStateImplCopyWith<$Res> {
  __$$WriteSubscriptionOrderStateImplCopyWithImpl(
      _$WriteSubscriptionOrderStateImpl _value,
      $Res Function(_$WriteSubscriptionOrderStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of WriteSubscriptionOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionOrderData = null,
    Object? loading = null,
    Object? orders = null,
    Object? ordersTobeSend = null,
  }) {
    return _then(_$WriteSubscriptionOrderStateImpl(
      subscriptionOrderData: null == subscriptionOrderData
          ? _value.subscriptionOrderData
          : subscriptionOrderData // ignore: cast_nullable_to_non_nullable
              as SubscriptionOrderData,
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrderMetadata>,
      ordersTobeSend: null == ordersTobeSend
          ? _value._ordersTobeSend
          : ordersTobeSend // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrderMetadata>,
    ));
  }
}

/// @nodoc

class _$WriteSubscriptionOrderStateImpl
    implements _WriteSubscriptionOrderState {
  const _$WriteSubscriptionOrderStateImpl(
      {required this.subscriptionOrderData,
      this.loading = false,
      final List<SubscriptionOrderMetadata> orders = const [],
      final List<SubscriptionOrderMetadata> ordersTobeSend = const []})
      : _orders = orders,
        _ordersTobeSend = ordersTobeSend;

  @override
  final SubscriptionOrderData subscriptionOrderData;
  @override
  @JsonKey()
  final bool loading;
  final List<SubscriptionOrderMetadata> _orders;
  @override
  @JsonKey()
  List<SubscriptionOrderMetadata> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  final List<SubscriptionOrderMetadata> _ordersTobeSend;
  @override
  @JsonKey()
  List<SubscriptionOrderMetadata> get ordersTobeSend {
    if (_ordersTobeSend is EqualUnmodifiableListView) return _ordersTobeSend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ordersTobeSend);
  }

  @override
  String toString() {
    return 'WriteSubscriptionOrderState(subscriptionOrderData: $subscriptionOrderData, loading: $loading, orders: $orders, ordersTobeSend: $ordersTobeSend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WriteSubscriptionOrderStateImpl &&
            (identical(other.subscriptionOrderData, subscriptionOrderData) ||
                other.subscriptionOrderData == subscriptionOrderData) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            const DeepCollectionEquality()
                .equals(other._ordersTobeSend, _ordersTobeSend));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      subscriptionOrderData,
      loading,
      const DeepCollectionEquality().hash(_orders),
      const DeepCollectionEquality().hash(_ordersTobeSend));

  /// Create a copy of WriteSubscriptionOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WriteSubscriptionOrderStateImplCopyWith<_$WriteSubscriptionOrderStateImpl>
      get copyWith => __$$WriteSubscriptionOrderStateImplCopyWithImpl<
          _$WriteSubscriptionOrderStateImpl>(this, _$identity);
}

abstract class _WriteSubscriptionOrderState
    implements WriteSubscriptionOrderState {
  const factory _WriteSubscriptionOrderState(
          {required final SubscriptionOrderData subscriptionOrderData,
          final bool loading,
          final List<SubscriptionOrderMetadata> orders,
          final List<SubscriptionOrderMetadata> ordersTobeSend}) =
      _$WriteSubscriptionOrderStateImpl;

  @override
  SubscriptionOrderData get subscriptionOrderData;
  @override
  bool get loading;
  @override
  List<SubscriptionOrderMetadata> get orders;
  @override
  List<SubscriptionOrderMetadata> get ordersTobeSend;

  /// Create a copy of WriteSubscriptionOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WriteSubscriptionOrderStateImplCopyWith<_$WriteSubscriptionOrderStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
