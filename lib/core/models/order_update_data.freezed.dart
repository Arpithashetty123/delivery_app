// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_update_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderUpdateData _$OrderUpdateDataFromJson(Map<String, dynamic> json) {
  return _OrderUpdateData.fromJson(json);
}

/// @nodoc
mixin _$OrderUpdateData {
  String get id => throw _privateConstructorUsedError;
  String get deliveryId => throw _privateConstructorUsedError;
  DeliveryStatus get status => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;

  /// Serializes this OrderUpdateData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderUpdateDataCopyWith<OrderUpdateData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderUpdateDataCopyWith<$Res> {
  factory $OrderUpdateDataCopyWith(
          OrderUpdateData value, $Res Function(OrderUpdateData) then) =
      _$OrderUpdateDataCopyWithImpl<$Res, OrderUpdateData>;
  @useResult
  $Res call(
      {String id, String deliveryId, DeliveryStatus status, String? reason});
}

/// @nodoc
class _$OrderUpdateDataCopyWithImpl<$Res, $Val extends OrderUpdateData>
    implements $OrderUpdateDataCopyWith<$Res> {
  _$OrderUpdateDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deliveryId = null,
    Object? status = null,
    Object? reason = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: null == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as DeliveryStatus,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderUpdateDataImplCopyWith<$Res>
    implements $OrderUpdateDataCopyWith<$Res> {
  factory _$$OrderUpdateDataImplCopyWith(_$OrderUpdateDataImpl value,
          $Res Function(_$OrderUpdateDataImpl) then) =
      __$$OrderUpdateDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String deliveryId, DeliveryStatus status, String? reason});
}

/// @nodoc
class __$$OrderUpdateDataImplCopyWithImpl<$Res>
    extends _$OrderUpdateDataCopyWithImpl<$Res, _$OrderUpdateDataImpl>
    implements _$$OrderUpdateDataImplCopyWith<$Res> {
  __$$OrderUpdateDataImplCopyWithImpl(
      _$OrderUpdateDataImpl _value, $Res Function(_$OrderUpdateDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deliveryId = null,
    Object? status = null,
    Object? reason = freezed,
  }) {
    return _then(_$OrderUpdateDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: null == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as DeliveryStatus,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderUpdateDataImpl implements _OrderUpdateData {
  const _$OrderUpdateDataImpl(
      {required this.id,
      required this.deliveryId,
      required this.status,
      this.reason});

  factory _$OrderUpdateDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderUpdateDataImplFromJson(json);

  @override
  final String id;
  @override
  final String deliveryId;
  @override
  final DeliveryStatus status;
  @override
  final String? reason;

  @override
  String toString() {
    return 'OrderUpdateData(id: $id, deliveryId: $deliveryId, status: $status, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderUpdateDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deliveryId, deliveryId) ||
                other.deliveryId == deliveryId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, deliveryId, status, reason);

  /// Create a copy of OrderUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderUpdateDataImplCopyWith<_$OrderUpdateDataImpl> get copyWith =>
      __$$OrderUpdateDataImplCopyWithImpl<_$OrderUpdateDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderUpdateDataImplToJson(
      this,
    );
  }
}

abstract class _OrderUpdateData implements OrderUpdateData {
  const factory _OrderUpdateData(
      {required final String id,
      required final String deliveryId,
      required final DeliveryStatus status,
      final String? reason}) = _$OrderUpdateDataImpl;

  factory _OrderUpdateData.fromJson(Map<String, dynamic> json) =
      _$OrderUpdateDataImpl.fromJson;

  @override
  String get id;
  @override
  String get deliveryId;
  @override
  DeliveryStatus get status;
  @override
  String? get reason;

  /// Create a copy of OrderUpdateData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderUpdateDataImplCopyWith<_$OrderUpdateDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
