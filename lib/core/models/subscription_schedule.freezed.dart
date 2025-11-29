// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionSchedule _$SubscriptionScheduleFromJson(Map<String, dynamic> json) {
  return _SubscriptionSchedule.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionSchedule {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String? get storeId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get deliveryTime => throw _privateConstructorUsedError;
  SubscriptionOrderGenerateTime get orderGenerateTime =>
      throw _privateConstructorUsedError;
  SubscriptionPaymentCutOffTime get paymentCutOffTime =>
      throw _privateConstructorUsedError;
  bool? get deliveryPartnerAssigned => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionSchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionScheduleCopyWith<SubscriptionSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionScheduleCopyWith<$Res> {
  factory $SubscriptionScheduleCopyWith(SubscriptionSchedule value,
          $Res Function(SubscriptionSchedule) then) =
      _$SubscriptionScheduleCopyWithImpl<$Res, SubscriptionSchedule>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String? storeId,
      String name,
      String deliveryTime,
      SubscriptionOrderGenerateTime orderGenerateTime,
      SubscriptionPaymentCutOffTime paymentCutOffTime,
      bool? deliveryPartnerAssigned,
      DateTime? deletedAt,
      DateTime? createdAt,
      DateTime? updatedAt});

  $SubscriptionOrderGenerateTimeCopyWith<$Res> get orderGenerateTime;
  $SubscriptionPaymentCutOffTimeCopyWith<$Res> get paymentCutOffTime;
}

/// @nodoc
class _$SubscriptionScheduleCopyWithImpl<$Res,
        $Val extends SubscriptionSchedule>
    implements $SubscriptionScheduleCopyWith<$Res> {
  _$SubscriptionScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = freezed,
    Object? name = null,
    Object? deliveryTime = null,
    Object? orderGenerateTime = null,
    Object? paymentCutOffTime = null,
    Object? deliveryPartnerAssigned = freezed,
    Object? deletedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: freezed == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryTime: null == deliveryTime
          ? _value.deliveryTime
          : deliveryTime // ignore: cast_nullable_to_non_nullable
              as String,
      orderGenerateTime: null == orderGenerateTime
          ? _value.orderGenerateTime
          : orderGenerateTime // ignore: cast_nullable_to_non_nullable
              as SubscriptionOrderGenerateTime,
      paymentCutOffTime: null == paymentCutOffTime
          ? _value.paymentCutOffTime
          : paymentCutOffTime // ignore: cast_nullable_to_non_nullable
              as SubscriptionPaymentCutOffTime,
      deliveryPartnerAssigned: freezed == deliveryPartnerAssigned
          ? _value.deliveryPartnerAssigned
          : deliveryPartnerAssigned // ignore: cast_nullable_to_non_nullable
              as bool?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionOrderGenerateTimeCopyWith<$Res> get orderGenerateTime {
    return $SubscriptionOrderGenerateTimeCopyWith<$Res>(
        _value.orderGenerateTime, (value) {
      return _then(_value.copyWith(orderGenerateTime: value) as $Val);
    });
  }

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionPaymentCutOffTimeCopyWith<$Res> get paymentCutOffTime {
    return $SubscriptionPaymentCutOffTimeCopyWith<$Res>(
        _value.paymentCutOffTime, (value) {
      return _then(_value.copyWith(paymentCutOffTime: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionScheduleImplCopyWith<$Res>
    implements $SubscriptionScheduleCopyWith<$Res> {
  factory _$$SubscriptionScheduleImplCopyWith(_$SubscriptionScheduleImpl value,
          $Res Function(_$SubscriptionScheduleImpl) then) =
      __$$SubscriptionScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String? storeId,
      String name,
      String deliveryTime,
      SubscriptionOrderGenerateTime orderGenerateTime,
      SubscriptionPaymentCutOffTime paymentCutOffTime,
      bool? deliveryPartnerAssigned,
      DateTime? deletedAt,
      DateTime? createdAt,
      DateTime? updatedAt});

  @override
  $SubscriptionOrderGenerateTimeCopyWith<$Res> get orderGenerateTime;
  @override
  $SubscriptionPaymentCutOffTimeCopyWith<$Res> get paymentCutOffTime;
}

/// @nodoc
class __$$SubscriptionScheduleImplCopyWithImpl<$Res>
    extends _$SubscriptionScheduleCopyWithImpl<$Res, _$SubscriptionScheduleImpl>
    implements _$$SubscriptionScheduleImplCopyWith<$Res> {
  __$$SubscriptionScheduleImplCopyWithImpl(_$SubscriptionScheduleImpl _value,
      $Res Function(_$SubscriptionScheduleImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = freezed,
    Object? name = null,
    Object? deliveryTime = null,
    Object? orderGenerateTime = null,
    Object? paymentCutOffTime = null,
    Object? deliveryPartnerAssigned = freezed,
    Object? deletedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SubscriptionScheduleImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: freezed == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryTime: null == deliveryTime
          ? _value.deliveryTime
          : deliveryTime // ignore: cast_nullable_to_non_nullable
              as String,
      orderGenerateTime: null == orderGenerateTime
          ? _value.orderGenerateTime
          : orderGenerateTime // ignore: cast_nullable_to_non_nullable
              as SubscriptionOrderGenerateTime,
      paymentCutOffTime: null == paymentCutOffTime
          ? _value.paymentCutOffTime
          : paymentCutOffTime // ignore: cast_nullable_to_non_nullable
              as SubscriptionPaymentCutOffTime,
      deliveryPartnerAssigned: freezed == deliveryPartnerAssigned
          ? _value.deliveryPartnerAssigned
          : deliveryPartnerAssigned // ignore: cast_nullable_to_non_nullable
              as bool?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionScheduleImpl implements _SubscriptionSchedule {
  const _$SubscriptionScheduleImpl(
      {@JsonKey(name: '_id') required this.id,
      this.storeId,
      required this.name,
      required this.deliveryTime,
      required this.orderGenerateTime,
      required this.paymentCutOffTime,
      this.deliveryPartnerAssigned,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  factory _$SubscriptionScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionScheduleImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String? storeId;
  @override
  final String name;
  @override
  final String deliveryTime;
  @override
  final SubscriptionOrderGenerateTime orderGenerateTime;
  @override
  final SubscriptionPaymentCutOffTime paymentCutOffTime;
  @override
  final bool? deliveryPartnerAssigned;
  @override
  final DateTime? deletedAt;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SubscriptionSchedule(id: $id, storeId: $storeId, name: $name, deliveryTime: $deliveryTime, orderGenerateTime: $orderGenerateTime, paymentCutOffTime: $paymentCutOffTime, deliveryPartnerAssigned: $deliveryPartnerAssigned, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionScheduleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.deliveryTime, deliveryTime) ||
                other.deliveryTime == deliveryTime) &&
            (identical(other.orderGenerateTime, orderGenerateTime) ||
                other.orderGenerateTime == orderGenerateTime) &&
            (identical(other.paymentCutOffTime, paymentCutOffTime) ||
                other.paymentCutOffTime == paymentCutOffTime) &&
            (identical(
                    other.deliveryPartnerAssigned, deliveryPartnerAssigned) ||
                other.deliveryPartnerAssigned == deliveryPartnerAssigned) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      storeId,
      name,
      deliveryTime,
      orderGenerateTime,
      paymentCutOffTime,
      deliveryPartnerAssigned,
      deletedAt,
      createdAt,
      updatedAt);

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionScheduleImplCopyWith<_$SubscriptionScheduleImpl>
      get copyWith =>
          __$$SubscriptionScheduleImplCopyWithImpl<_$SubscriptionScheduleImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionScheduleImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionSchedule implements SubscriptionSchedule {
  const factory _SubscriptionSchedule(
      {@JsonKey(name: '_id') required final String id,
      final String? storeId,
      required final String name,
      required final String deliveryTime,
      required final SubscriptionOrderGenerateTime orderGenerateTime,
      required final SubscriptionPaymentCutOffTime paymentCutOffTime,
      final bool? deliveryPartnerAssigned,
      final DateTime? deletedAt,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$SubscriptionScheduleImpl;

  factory _SubscriptionSchedule.fromJson(Map<String, dynamic> json) =
      _$SubscriptionScheduleImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String? get storeId;
  @override
  String get name;
  @override
  String get deliveryTime;
  @override
  SubscriptionOrderGenerateTime get orderGenerateTime;
  @override
  SubscriptionPaymentCutOffTime get paymentCutOffTime;
  @override
  bool? get deliveryPartnerAssigned;
  @override
  DateTime? get deletedAt;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of SubscriptionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionScheduleImplCopyWith<_$SubscriptionScheduleImpl>
      get copyWith => throw _privateConstructorUsedError;
}
