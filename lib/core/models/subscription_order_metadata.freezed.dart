// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_order_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionOrderMetadata _$SubscriptionOrderMetadataFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionOrderMetadata.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionOrderMetadata {
  String get id => throw _privateConstructorUsedError;
  String? get deliveryId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get partialDelivery => throw _privateConstructorUsedError;
  num? get deliveredQuantity => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionOrderMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionOrderMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionOrderMetadataCopyWith<SubscriptionOrderMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionOrderMetadataCopyWith<$Res> {
  factory $SubscriptionOrderMetadataCopyWith(SubscriptionOrderMetadata value,
          $Res Function(SubscriptionOrderMetadata) then) =
      _$SubscriptionOrderMetadataCopyWithImpl<$Res, SubscriptionOrderMetadata>;
  @useResult
  $Res call(
      {String id,
      String? deliveryId,
      String status,
      bool partialDelivery,
      num? deliveredQuantity,
      String? reason});
}

/// @nodoc
class _$SubscriptionOrderMetadataCopyWithImpl<$Res,
        $Val extends SubscriptionOrderMetadata>
    implements $SubscriptionOrderMetadataCopyWith<$Res> {
  _$SubscriptionOrderMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionOrderMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deliveryId = freezed,
    Object? status = null,
    Object? partialDelivery = null,
    Object? deliveredQuantity = freezed,
    Object? reason = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: freezed == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      partialDelivery: null == partialDelivery
          ? _value.partialDelivery
          : partialDelivery // ignore: cast_nullable_to_non_nullable
              as bool,
      deliveredQuantity: freezed == deliveredQuantity
          ? _value.deliveredQuantity
          : deliveredQuantity // ignore: cast_nullable_to_non_nullable
              as num?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionOrderMetadataImplCopyWith<$Res>
    implements $SubscriptionOrderMetadataCopyWith<$Res> {
  factory _$$SubscriptionOrderMetadataImplCopyWith(
          _$SubscriptionOrderMetadataImpl value,
          $Res Function(_$SubscriptionOrderMetadataImpl) then) =
      __$$SubscriptionOrderMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? deliveryId,
      String status,
      bool partialDelivery,
      num? deliveredQuantity,
      String? reason});
}

/// @nodoc
class __$$SubscriptionOrderMetadataImplCopyWithImpl<$Res>
    extends _$SubscriptionOrderMetadataCopyWithImpl<$Res,
        _$SubscriptionOrderMetadataImpl>
    implements _$$SubscriptionOrderMetadataImplCopyWith<$Res> {
  __$$SubscriptionOrderMetadataImplCopyWithImpl(
      _$SubscriptionOrderMetadataImpl _value,
      $Res Function(_$SubscriptionOrderMetadataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionOrderMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deliveryId = freezed,
    Object? status = null,
    Object? partialDelivery = null,
    Object? deliveredQuantity = freezed,
    Object? reason = freezed,
  }) {
    return _then(_$SubscriptionOrderMetadataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryId: freezed == deliveryId
          ? _value.deliveryId
          : deliveryId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      partialDelivery: null == partialDelivery
          ? _value.partialDelivery
          : partialDelivery // ignore: cast_nullable_to_non_nullable
              as bool,
      deliveredQuantity: freezed == deliveredQuantity
          ? _value.deliveredQuantity
          : deliveredQuantity // ignore: cast_nullable_to_non_nullable
              as num?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionOrderMetadataImpl implements _SubscriptionOrderMetadata {
  const _$SubscriptionOrderMetadataImpl(
      {required this.id,
      this.deliveryId,
      required this.status,
      required this.partialDelivery,
      this.deliveredQuantity,
      this.reason});

  factory _$SubscriptionOrderMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionOrderMetadataImplFromJson(json);

  @override
  final String id;
  @override
  final String? deliveryId;
  @override
  final String status;
  @override
  final bool partialDelivery;
  @override
  final num? deliveredQuantity;
  @override
  final String? reason;

  @override
  String toString() {
    return 'SubscriptionOrderMetadata(id: $id, deliveryId: $deliveryId, status: $status, partialDelivery: $partialDelivery, deliveredQuantity: $deliveredQuantity, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionOrderMetadataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deliveryId, deliveryId) ||
                other.deliveryId == deliveryId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.partialDelivery, partialDelivery) ||
                other.partialDelivery == partialDelivery) &&
            (identical(other.deliveredQuantity, deliveredQuantity) ||
                other.deliveredQuantity == deliveredQuantity) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, deliveryId, status,
      partialDelivery, deliveredQuantity, reason);

  /// Create a copy of SubscriptionOrderMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionOrderMetadataImplCopyWith<_$SubscriptionOrderMetadataImpl>
      get copyWith => __$$SubscriptionOrderMetadataImplCopyWithImpl<
          _$SubscriptionOrderMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionOrderMetadataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionOrderMetadata implements SubscriptionOrderMetadata {
  const factory _SubscriptionOrderMetadata(
      {required final String id,
      final String? deliveryId,
      required final String status,
      required final bool partialDelivery,
      final num? deliveredQuantity,
      final String? reason}) = _$SubscriptionOrderMetadataImpl;

  factory _SubscriptionOrderMetadata.fromJson(Map<String, dynamic> json) =
      _$SubscriptionOrderMetadataImpl.fromJson;

  @override
  String get id;
  @override
  String? get deliveryId;
  @override
  String get status;
  @override
  bool get partialDelivery;
  @override
  num? get deliveredQuantity;
  @override
  String? get reason;

  /// Create a copy of SubscriptionOrderMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionOrderMetadataImplCopyWith<_$SubscriptionOrderMetadataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
