// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_group_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderGroupParams _$OrderGroupParamsFromJson(Map<String, dynamic> json) {
  return _OrderGroupParams.fromJson(json);
}

/// @nodoc
mixin _$OrderGroupParams {
  String get customerId => throw _privateConstructorUsedError;
  List<OrderParams> get orders => throw _privateConstructorUsedError;

  /// Serializes this OrderGroupParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderGroupParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderGroupParamsCopyWith<OrderGroupParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderGroupParamsCopyWith<$Res> {
  factory $OrderGroupParamsCopyWith(
          OrderGroupParams value, $Res Function(OrderGroupParams) then) =
      _$OrderGroupParamsCopyWithImpl<$Res, OrderGroupParams>;
  @useResult
  $Res call({String customerId, List<OrderParams> orders});
}

/// @nodoc
class _$OrderGroupParamsCopyWithImpl<$Res, $Val extends OrderGroupParams>
    implements $OrderGroupParamsCopyWith<$Res> {
  _$OrderGroupParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderGroupParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? orders = null,
  }) {
    return _then(_value.copyWith(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<OrderParams>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderGroupParamsImplCopyWith<$Res>
    implements $OrderGroupParamsCopyWith<$Res> {
  factory _$$OrderGroupParamsImplCopyWith(_$OrderGroupParamsImpl value,
          $Res Function(_$OrderGroupParamsImpl) then) =
      __$$OrderGroupParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String customerId, List<OrderParams> orders});
}

/// @nodoc
class __$$OrderGroupParamsImplCopyWithImpl<$Res>
    extends _$OrderGroupParamsCopyWithImpl<$Res, _$OrderGroupParamsImpl>
    implements _$$OrderGroupParamsImplCopyWith<$Res> {
  __$$OrderGroupParamsImplCopyWithImpl(_$OrderGroupParamsImpl _value,
      $Res Function(_$OrderGroupParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderGroupParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? orders = null,
  }) {
    return _then(_$OrderGroupParamsImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<OrderParams>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderGroupParamsImpl implements _OrderGroupParams {
  const _$OrderGroupParamsImpl(
      {required this.customerId, required final List<OrderParams> orders})
      : _orders = orders;

  factory _$OrderGroupParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderGroupParamsImplFromJson(json);

  @override
  final String customerId;
  final List<OrderParams> _orders;
  @override
  List<OrderParams> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  @override
  String toString() {
    return 'OrderGroupParams(customerId: $customerId, orders: $orders)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderGroupParamsImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            const DeepCollectionEquality().equals(other._orders, _orders));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, customerId, const DeepCollectionEquality().hash(_orders));

  /// Create a copy of OrderGroupParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderGroupParamsImplCopyWith<_$OrderGroupParamsImpl> get copyWith =>
      __$$OrderGroupParamsImplCopyWithImpl<_$OrderGroupParamsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderGroupParamsImplToJson(
      this,
    );
  }
}

abstract class _OrderGroupParams implements OrderGroupParams {
  const factory _OrderGroupParams(
      {required final String customerId,
      required final List<OrderParams> orders}) = _$OrderGroupParamsImpl;

  factory _OrderGroupParams.fromJson(Map<String, dynamic> json) =
      _$OrderGroupParamsImpl.fromJson;

  @override
  String get customerId;
  @override
  List<OrderParams> get orders;

  /// Create a copy of OrderGroupParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderGroupParamsImplCopyWith<_$OrderGroupParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
