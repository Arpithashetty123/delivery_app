// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_coordinates.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionCoordinates _$SubscriptionCoordinatesFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionCoordinates.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionCoordinates {
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionCoordinates to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionCoordinates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCoordinatesCopyWith<SubscriptionCoordinates> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCoordinatesCopyWith<$Res> {
  factory $SubscriptionCoordinatesCopyWith(SubscriptionCoordinates value,
          $Res Function(SubscriptionCoordinates) then) =
      _$SubscriptionCoordinatesCopyWithImpl<$Res, SubscriptionCoordinates>;
  @useResult
  $Res call({double lat, double lng});
}

/// @nodoc
class _$SubscriptionCoordinatesCopyWithImpl<$Res,
        $Val extends SubscriptionCoordinates>
    implements $SubscriptionCoordinatesCopyWith<$Res> {
  _$SubscriptionCoordinatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionCoordinates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lat = null,
    Object? lng = null,
  }) {
    return _then(_value.copyWith(
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionCoordinatesImplCopyWith<$Res>
    implements $SubscriptionCoordinatesCopyWith<$Res> {
  factory _$$SubscriptionCoordinatesImplCopyWith(
          _$SubscriptionCoordinatesImpl value,
          $Res Function(_$SubscriptionCoordinatesImpl) then) =
      __$$SubscriptionCoordinatesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double lat, double lng});
}

/// @nodoc
class __$$SubscriptionCoordinatesImplCopyWithImpl<$Res>
    extends _$SubscriptionCoordinatesCopyWithImpl<$Res,
        _$SubscriptionCoordinatesImpl>
    implements _$$SubscriptionCoordinatesImplCopyWith<$Res> {
  __$$SubscriptionCoordinatesImplCopyWithImpl(
      _$SubscriptionCoordinatesImpl _value,
      $Res Function(_$SubscriptionCoordinatesImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionCoordinates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lat = null,
    Object? lng = null,
  }) {
    return _then(_$SubscriptionCoordinatesImpl(
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionCoordinatesImpl implements _SubscriptionCoordinates {
  const _$SubscriptionCoordinatesImpl({required this.lat, required this.lng});

  factory _$SubscriptionCoordinatesImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionCoordinatesImplFromJson(json);

  @override
  final double lat;
  @override
  final double lng;

  @override
  String toString() {
    return 'SubscriptionCoordinates(lat: $lat, lng: $lng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionCoordinatesImpl &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lat, lng);

  /// Create a copy of SubscriptionCoordinates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionCoordinatesImplCopyWith<_$SubscriptionCoordinatesImpl>
      get copyWith => __$$SubscriptionCoordinatesImplCopyWithImpl<
          _$SubscriptionCoordinatesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionCoordinatesImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionCoordinates implements SubscriptionCoordinates {
  const factory _SubscriptionCoordinates(
      {required final double lat,
      required final double lng}) = _$SubscriptionCoordinatesImpl;

  factory _SubscriptionCoordinates.fromJson(Map<String, dynamic> json) =
      _$SubscriptionCoordinatesImpl.fromJson;

  @override
  double get lat;
  @override
  double get lng;

  /// Create a copy of SubscriptionCoordinates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionCoordinatesImplCopyWith<_$SubscriptionCoordinatesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
