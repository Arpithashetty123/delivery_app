// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_pickup_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionPickupPoint _$SubscriptionPickupPointFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionPickupPoint.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionPickupPoint {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get storeId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  SubscriptionCoordinates get coordinates => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionPickupPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionPickupPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionPickupPointCopyWith<SubscriptionPickupPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionPickupPointCopyWith<$Res> {
  factory $SubscriptionPickupPointCopyWith(SubscriptionPickupPoint value,
          $Res Function(SubscriptionPickupPoint) then) =
      _$SubscriptionPickupPointCopyWithImpl<$Res, SubscriptionPickupPoint>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String storeId,
      String name,
      String address,
      SubscriptionCoordinates coordinates,
      DateTime? deletedAt,
      DateTime createdAt,
      DateTime updatedAt,
      @JsonKey(name: '__v') int? v});

  $SubscriptionCoordinatesCopyWith<$Res> get coordinates;
}

/// @nodoc
class _$SubscriptionPickupPointCopyWithImpl<$Res,
        $Val extends SubscriptionPickupPoint>
    implements $SubscriptionPickupPointCopyWith<$Res> {
  _$SubscriptionPickupPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionPickupPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? name = null,
    Object? address = null,
    Object? coordinates = null,
    Object? deletedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? v = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      coordinates: null == coordinates
          ? _value.coordinates
          : coordinates // ignore: cast_nullable_to_non_nullable
              as SubscriptionCoordinates,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      v: freezed == v
          ? _value.v
          : v // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  /// Create a copy of SubscriptionPickupPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionCoordinatesCopyWith<$Res> get coordinates {
    return $SubscriptionCoordinatesCopyWith<$Res>(_value.coordinates, (value) {
      return _then(_value.copyWith(coordinates: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionPickupPointImplCopyWith<$Res>
    implements $SubscriptionPickupPointCopyWith<$Res> {
  factory _$$SubscriptionPickupPointImplCopyWith(
          _$SubscriptionPickupPointImpl value,
          $Res Function(_$SubscriptionPickupPointImpl) then) =
      __$$SubscriptionPickupPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String storeId,
      String name,
      String address,
      SubscriptionCoordinates coordinates,
      DateTime? deletedAt,
      DateTime createdAt,
      DateTime updatedAt,
      @JsonKey(name: '__v') int? v});

  @override
  $SubscriptionCoordinatesCopyWith<$Res> get coordinates;
}

/// @nodoc
class __$$SubscriptionPickupPointImplCopyWithImpl<$Res>
    extends _$SubscriptionPickupPointCopyWithImpl<$Res,
        _$SubscriptionPickupPointImpl>
    implements _$$SubscriptionPickupPointImplCopyWith<$Res> {
  __$$SubscriptionPickupPointImplCopyWithImpl(
      _$SubscriptionPickupPointImpl _value,
      $Res Function(_$SubscriptionPickupPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionPickupPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? name = null,
    Object? address = null,
    Object? coordinates = null,
    Object? deletedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? v = freezed,
  }) {
    return _then(_$SubscriptionPickupPointImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      coordinates: null == coordinates
          ? _value.coordinates
          : coordinates // ignore: cast_nullable_to_non_nullable
              as SubscriptionCoordinates,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      v: freezed == v
          ? _value.v
          : v // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionPickupPointImpl implements _SubscriptionPickupPoint {
  const _$SubscriptionPickupPointImpl(
      {@JsonKey(name: '_id') required this.id,
      required this.storeId,
      required this.name,
      required this.address,
      required this.coordinates,
      this.deletedAt,
      required this.createdAt,
      required this.updatedAt,
      @JsonKey(name: '__v') this.v});

  factory _$SubscriptionPickupPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionPickupPointImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String storeId;
  @override
  final String name;
  @override
  final String address;
  @override
  final SubscriptionCoordinates coordinates;
  @override
  final DateTime? deletedAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey(name: '__v')
  final int? v;

  @override
  String toString() {
    return 'SubscriptionPickupPoint(id: $id, storeId: $storeId, name: $name, address: $address, coordinates: $coordinates, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionPickupPointImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.coordinates, coordinates) ||
                other.coordinates == coordinates) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, storeId, name, address,
      coordinates, deletedAt, createdAt, updatedAt, v);

  /// Create a copy of SubscriptionPickupPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionPickupPointImplCopyWith<_$SubscriptionPickupPointImpl>
      get copyWith => __$$SubscriptionPickupPointImplCopyWithImpl<
          _$SubscriptionPickupPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionPickupPointImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionPickupPoint implements SubscriptionPickupPoint {
  const factory _SubscriptionPickupPoint(
      {@JsonKey(name: '_id') required final String id,
      required final String storeId,
      required final String name,
      required final String address,
      required final SubscriptionCoordinates coordinates,
      final DateTime? deletedAt,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      @JsonKey(name: '__v') final int? v}) = _$SubscriptionPickupPointImpl;

  factory _SubscriptionPickupPoint.fromJson(Map<String, dynamic> json) =
      _$SubscriptionPickupPointImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get storeId;
  @override
  String get name;
  @override
  String get address;
  @override
  SubscriptionCoordinates get coordinates;
  @override
  DateTime? get deletedAt;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;

  /// Create a copy of SubscriptionPickupPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionPickupPointImplCopyWith<_$SubscriptionPickupPointImpl>
      get copyWith => throw _privateConstructorUsedError;
}
