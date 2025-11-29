// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Location _$LocationFromJson(Map<String, dynamic> json) {
  return _Location.fromJson(json);
}

/// @nodoc
mixin _$Location {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;

  /// Serializes this Location to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationCopyWith<Location> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationCopyWith<$Res> {
  factory $LocationCopyWith(Location value, $Res Function(Location) then) =
      _$LocationCopyWithImpl<$Res, Location>;
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class _$LocationCopyWithImpl<$Res, $Val extends Location>
    implements $LocationCopyWith<$Res> {
  _$LocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationImplCopyWith<$Res>
    implements $LocationCopyWith<$Res> {
  factory _$$LocationImplCopyWith(
          _$LocationImpl value, $Res Function(_$LocationImpl) then) =
      __$$LocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class __$$LocationImplCopyWithImpl<$Res>
    extends _$LocationCopyWithImpl<$Res, _$LocationImpl>
    implements _$$LocationImplCopyWith<$Res> {
  __$$LocationImplCopyWithImpl(
      _$LocationImpl _value, $Res Function(_$LocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_$LocationImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationImpl implements _Location {
  const _$LocationImpl({required this.latitude, required this.longitude});

  factory _$LocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;

  @override
  String toString() {
    return 'Location(latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude);

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      __$$LocationImplCopyWithImpl<_$LocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationImplToJson(
      this,
    );
  }
}

abstract class _Location implements Location {
  const factory _Location(
      {required final double latitude,
      required final double longitude}) = _$LocationImpl;

  factory _Location.fromJson(Map<String, dynamic> json) =
      _$LocationImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderLocation _$OrderLocationFromJson(Map<String, dynamic> json) {
  return _OrderLocation.fromJson(json);
}

/// @nodoc
mixin _$OrderLocation {
  String get storeId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  List<String>? get orderIds => throw _privateConstructorUsedError;
  Location? get startLocation => throw _privateConstructorUsedError;
  Location? get currentLocation => throw _privateConstructorUsedError;
  Location? get endLocation => throw _privateConstructorUsedError;
  double? get speed => throw _privateConstructorUsedError;
  @JsonKey(name: 'bearing')
  double? get heading => throw _privateConstructorUsedError;
  @JsonKey(name: 'timestamp')
  double? get timestamp => throw _privateConstructorUsedError;
  String? get cancelledMessage => throw _privateConstructorUsedError;

  /// Serializes this OrderLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderLocationCopyWith<OrderLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderLocationCopyWith<$Res> {
  factory $OrderLocationCopyWith(
          OrderLocation value, $Res Function(OrderLocation) then) =
      _$OrderLocationCopyWithImpl<$Res, OrderLocation>;
  @useResult
  $Res call(
      {String storeId,
      String userId,
      List<String>? orderIds,
      Location? startLocation,
      Location? currentLocation,
      Location? endLocation,
      double? speed,
      @JsonKey(name: 'bearing') double? heading,
      @JsonKey(name: 'timestamp') double? timestamp,
      String? cancelledMessage});

  $LocationCopyWith<$Res>? get startLocation;
  $LocationCopyWith<$Res>? get currentLocation;
  $LocationCopyWith<$Res>? get endLocation;
}

/// @nodoc
class _$OrderLocationCopyWithImpl<$Res, $Val extends OrderLocation>
    implements $OrderLocationCopyWith<$Res> {
  _$OrderLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = null,
    Object? userId = null,
    Object? orderIds = freezed,
    Object? startLocation = freezed,
    Object? currentLocation = freezed,
    Object? endLocation = freezed,
    Object? speed = freezed,
    Object? heading = freezed,
    Object? timestamp = freezed,
    Object? cancelledMessage = freezed,
  }) {
    return _then(_value.copyWith(
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      orderIds: freezed == orderIds
          ? _value.orderIds
          : orderIds // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      startLocation: freezed == startLocation
          ? _value.startLocation
          : startLocation // ignore: cast_nullable_to_non_nullable
              as Location?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as Location?,
      endLocation: freezed == endLocation
          ? _value.endLocation
          : endLocation // ignore: cast_nullable_to_non_nullable
              as Location?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as double?,
      cancelledMessage: freezed == cancelledMessage
          ? _value.cancelledMessage
          : cancelledMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res>? get startLocation {
    if (_value.startLocation == null) {
      return null;
    }

    return $LocationCopyWith<$Res>(_value.startLocation!, (value) {
      return _then(_value.copyWith(startLocation: value) as $Val);
    });
  }

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res>? get currentLocation {
    if (_value.currentLocation == null) {
      return null;
    }

    return $LocationCopyWith<$Res>(_value.currentLocation!, (value) {
      return _then(_value.copyWith(currentLocation: value) as $Val);
    });
  }

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res>? get endLocation {
    if (_value.endLocation == null) {
      return null;
    }

    return $LocationCopyWith<$Res>(_value.endLocation!, (value) {
      return _then(_value.copyWith(endLocation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderLocationImplCopyWith<$Res>
    implements $OrderLocationCopyWith<$Res> {
  factory _$$OrderLocationImplCopyWith(
          _$OrderLocationImpl value, $Res Function(_$OrderLocationImpl) then) =
      __$$OrderLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String storeId,
      String userId,
      List<String>? orderIds,
      Location? startLocation,
      Location? currentLocation,
      Location? endLocation,
      double? speed,
      @JsonKey(name: 'bearing') double? heading,
      @JsonKey(name: 'timestamp') double? timestamp,
      String? cancelledMessage});

  @override
  $LocationCopyWith<$Res>? get startLocation;
  @override
  $LocationCopyWith<$Res>? get currentLocation;
  @override
  $LocationCopyWith<$Res>? get endLocation;
}

/// @nodoc
class __$$OrderLocationImplCopyWithImpl<$Res>
    extends _$OrderLocationCopyWithImpl<$Res, _$OrderLocationImpl>
    implements _$$OrderLocationImplCopyWith<$Res> {
  __$$OrderLocationImplCopyWithImpl(
      _$OrderLocationImpl _value, $Res Function(_$OrderLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = null,
    Object? userId = null,
    Object? orderIds = freezed,
    Object? startLocation = freezed,
    Object? currentLocation = freezed,
    Object? endLocation = freezed,
    Object? speed = freezed,
    Object? heading = freezed,
    Object? timestamp = freezed,
    Object? cancelledMessage = freezed,
  }) {
    return _then(_$OrderLocationImpl(
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      orderIds: freezed == orderIds
          ? _value._orderIds
          : orderIds // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      startLocation: freezed == startLocation
          ? _value.startLocation
          : startLocation // ignore: cast_nullable_to_non_nullable
              as Location?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as Location?,
      endLocation: freezed == endLocation
          ? _value.endLocation
          : endLocation // ignore: cast_nullable_to_non_nullable
              as Location?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as double?,
      cancelledMessage: freezed == cancelledMessage
          ? _value.cancelledMessage
          : cancelledMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderLocationImpl implements _OrderLocation {
  const _$OrderLocationImpl(
      {required this.storeId,
      required this.userId,
      final List<String>? orderIds,
      this.startLocation,
      this.currentLocation,
      this.endLocation,
      this.speed,
      @JsonKey(name: 'bearing') this.heading,
      @JsonKey(name: 'timestamp') this.timestamp,
      this.cancelledMessage})
      : _orderIds = orderIds;

  factory _$OrderLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderLocationImplFromJson(json);

  @override
  final String storeId;
  @override
  final String userId;
  final List<String>? _orderIds;
  @override
  List<String>? get orderIds {
    final value = _orderIds;
    if (value == null) return null;
    if (_orderIds is EqualUnmodifiableListView) return _orderIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Location? startLocation;
  @override
  final Location? currentLocation;
  @override
  final Location? endLocation;
  @override
  final double? speed;
  @override
  @JsonKey(name: 'bearing')
  final double? heading;
  @override
  @JsonKey(name: 'timestamp')
  final double? timestamp;
  @override
  final String? cancelledMessage;

  @override
  String toString() {
    return 'OrderLocation(storeId: $storeId, userId: $userId, orderIds: $orderIds, startLocation: $startLocation, currentLocation: $currentLocation, endLocation: $endLocation, speed: $speed, heading: $heading, timestamp: $timestamp, cancelledMessage: $cancelledMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderLocationImpl &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality().equals(other._orderIds, _orderIds) &&
            (identical(other.startLocation, startLocation) ||
                other.startLocation == startLocation) &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation) &&
            (identical(other.endLocation, endLocation) ||
                other.endLocation == endLocation) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.cancelledMessage, cancelledMessage) ||
                other.cancelledMessage == cancelledMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      storeId,
      userId,
      const DeepCollectionEquality().hash(_orderIds),
      startLocation,
      currentLocation,
      endLocation,
      speed,
      heading,
      timestamp,
      cancelledMessage);

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderLocationImplCopyWith<_$OrderLocationImpl> get copyWith =>
      __$$OrderLocationImplCopyWithImpl<_$OrderLocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderLocationImplToJson(
      this,
    );
  }
}

abstract class _OrderLocation implements OrderLocation {
  const factory _OrderLocation(
      {required final String storeId,
      required final String userId,
      final List<String>? orderIds,
      final Location? startLocation,
      final Location? currentLocation,
      final Location? endLocation,
      final double? speed,
      @JsonKey(name: 'bearing') final double? heading,
      @JsonKey(name: 'timestamp') final double? timestamp,
      final String? cancelledMessage}) = _$OrderLocationImpl;

  factory _OrderLocation.fromJson(Map<String, dynamic> json) =
      _$OrderLocationImpl.fromJson;

  @override
  String get storeId;
  @override
  String get userId;
  @override
  List<String>? get orderIds;
  @override
  Location? get startLocation;
  @override
  Location? get currentLocation;
  @override
  Location? get endLocation;
  @override
  double? get speed;
  @override
  @JsonKey(name: 'bearing')
  double? get heading;
  @override
  @JsonKey(name: 'timestamp')
  double? get timestamp;
  @override
  String? get cancelledMessage;

  /// Create a copy of OrderLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderLocationImplCopyWith<_$OrderLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VerifyDeliveryOtp _$VerifyDeliveryOtpFromJson(Map<String, dynamic> json) {
  return _VerifyDeliveryOtp.fromJson(json);
}

/// @nodoc
mixin _$VerifyDeliveryOtp {
  String get identity => throw _privateConstructorUsedError;
  String get countryCode => throw _privateConstructorUsedError;
  String get otp => throw _privateConstructorUsedError;

  /// Serializes this VerifyDeliveryOtp to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VerifyDeliveryOtp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VerifyDeliveryOtpCopyWith<VerifyDeliveryOtp> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyDeliveryOtpCopyWith<$Res> {
  factory $VerifyDeliveryOtpCopyWith(
          VerifyDeliveryOtp value, $Res Function(VerifyDeliveryOtp) then) =
      _$VerifyDeliveryOtpCopyWithImpl<$Res, VerifyDeliveryOtp>;
  @useResult
  $Res call({String identity, String countryCode, String otp});
}

/// @nodoc
class _$VerifyDeliveryOtpCopyWithImpl<$Res, $Val extends VerifyDeliveryOtp>
    implements $VerifyDeliveryOtpCopyWith<$Res> {
  _$VerifyDeliveryOtpCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VerifyDeliveryOtp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? identity = null,
    Object? countryCode = null,
    Object? otp = null,
  }) {
    return _then(_value.copyWith(
      identity: null == identity
          ? _value.identity
          : identity // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerifyDeliveryOtpImplCopyWith<$Res>
    implements $VerifyDeliveryOtpCopyWith<$Res> {
  factory _$$VerifyDeliveryOtpImplCopyWith(_$VerifyDeliveryOtpImpl value,
          $Res Function(_$VerifyDeliveryOtpImpl) then) =
      __$$VerifyDeliveryOtpImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String identity, String countryCode, String otp});
}

/// @nodoc
class __$$VerifyDeliveryOtpImplCopyWithImpl<$Res>
    extends _$VerifyDeliveryOtpCopyWithImpl<$Res, _$VerifyDeliveryOtpImpl>
    implements _$$VerifyDeliveryOtpImplCopyWith<$Res> {
  __$$VerifyDeliveryOtpImplCopyWithImpl(_$VerifyDeliveryOtpImpl _value,
      $Res Function(_$VerifyDeliveryOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of VerifyDeliveryOtp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? identity = null,
    Object? countryCode = null,
    Object? otp = null,
  }) {
    return _then(_$VerifyDeliveryOtpImpl(
      identity: null == identity
          ? _value.identity
          : identity // ignore: cast_nullable_to_non_nullable
              as String,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyDeliveryOtpImpl implements _VerifyDeliveryOtp {
  const _$VerifyDeliveryOtpImpl(
      {required this.identity, required this.countryCode, required this.otp});

  factory _$VerifyDeliveryOtpImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyDeliveryOtpImplFromJson(json);

  @override
  final String identity;
  @override
  final String countryCode;
  @override
  final String otp;

  @override
  String toString() {
    return 'VerifyDeliveryOtp(identity: $identity, countryCode: $countryCode, otp: $otp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyDeliveryOtpImpl &&
            (identical(other.identity, identity) ||
                other.identity == identity) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, identity, countryCode, otp);

  /// Create a copy of VerifyDeliveryOtp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyDeliveryOtpImplCopyWith<_$VerifyDeliveryOtpImpl> get copyWith =>
      __$$VerifyDeliveryOtpImplCopyWithImpl<_$VerifyDeliveryOtpImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyDeliveryOtpImplToJson(
      this,
    );
  }
}

abstract class _VerifyDeliveryOtp implements VerifyDeliveryOtp {
  const factory _VerifyDeliveryOtp(
      {required final String identity,
      required final String countryCode,
      required final String otp}) = _$VerifyDeliveryOtpImpl;

  factory _VerifyDeliveryOtp.fromJson(Map<String, dynamic> json) =
      _$VerifyDeliveryOtpImpl.fromJson;

  @override
  String get identity;
  @override
  String get countryCode;
  @override
  String get otp;

  /// Create a copy of VerifyDeliveryOtp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyDeliveryOtpImplCopyWith<_$VerifyDeliveryOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
