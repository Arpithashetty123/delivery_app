// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionOrder _$SubscriptionOrderFromJson(Map<String, dynamic> json) {
  return _SubscriptionOrder.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionOrder {
  String get orderId => throw _privateConstructorUsedError;
  bool? get productPicked => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionOrder to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionOrderCopyWith<SubscriptionOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionOrderCopyWith<$Res> {
  factory $SubscriptionOrderCopyWith(
          SubscriptionOrder value, $Res Function(SubscriptionOrder) then) =
      _$SubscriptionOrderCopyWithImpl<$Res, SubscriptionOrder>;
  @useResult
  $Res call({String orderId, bool? productPicked});
}

/// @nodoc
class _$SubscriptionOrderCopyWithImpl<$Res, $Val extends SubscriptionOrder>
    implements $SubscriptionOrderCopyWith<$Res> {
  _$SubscriptionOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? productPicked = freezed,
  }) {
    return _then(_value.copyWith(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      productPicked: freezed == productPicked
          ? _value.productPicked
          : productPicked // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionOrderImplCopyWith<$Res>
    implements $SubscriptionOrderCopyWith<$Res> {
  factory _$$SubscriptionOrderImplCopyWith(_$SubscriptionOrderImpl value,
          $Res Function(_$SubscriptionOrderImpl) then) =
      __$$SubscriptionOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String orderId, bool? productPicked});
}

/// @nodoc
class __$$SubscriptionOrderImplCopyWithImpl<$Res>
    extends _$SubscriptionOrderCopyWithImpl<$Res, _$SubscriptionOrderImpl>
    implements _$$SubscriptionOrderImplCopyWith<$Res> {
  __$$SubscriptionOrderImplCopyWithImpl(_$SubscriptionOrderImpl _value,
      $Res Function(_$SubscriptionOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? productPicked = freezed,
  }) {
    return _then(_$SubscriptionOrderImpl(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      productPicked: freezed == productPicked
          ? _value.productPicked
          : productPicked // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionOrderImpl implements _SubscriptionOrder {
  const _$SubscriptionOrderImpl({required this.orderId, this.productPicked});

  factory _$SubscriptionOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionOrderImplFromJson(json);

  @override
  final String orderId;
  @override
  final bool? productPicked;

  @override
  String toString() {
    return 'SubscriptionOrder(orderId: $orderId, productPicked: $productPicked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionOrderImpl &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.productPicked, productPicked) ||
                other.productPicked == productPicked));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, orderId, productPicked);

  /// Create a copy of SubscriptionOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionOrderImplCopyWith<_$SubscriptionOrderImpl> get copyWith =>
      __$$SubscriptionOrderImplCopyWithImpl<_$SubscriptionOrderImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionOrderImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionOrder implements SubscriptionOrder {
  const factory _SubscriptionOrder(
      {required final String orderId,
      final bool? productPicked}) = _$SubscriptionOrderImpl;

  factory _SubscriptionOrder.fromJson(Map<String, dynamic> json) =
      _$SubscriptionOrderImpl.fromJson;

  @override
  String get orderId;
  @override
  bool? get productPicked;

  /// Create a copy of SubscriptionOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionOrderImplCopyWith<_$SubscriptionOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
