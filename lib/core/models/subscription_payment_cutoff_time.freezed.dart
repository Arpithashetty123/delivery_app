// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_payment_cutoff_time.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionPaymentCutOffTime _$SubscriptionPaymentCutOffTimeFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionPaymentCutOffTime.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionPaymentCutOffTime {
  String get time => throw _privateConstructorUsedError;
  String get day => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionPaymentCutOffTime to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionPaymentCutOffTime
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionPaymentCutOffTimeCopyWith<SubscriptionPaymentCutOffTime>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionPaymentCutOffTimeCopyWith<$Res> {
  factory $SubscriptionPaymentCutOffTimeCopyWith(
          SubscriptionPaymentCutOffTime value,
          $Res Function(SubscriptionPaymentCutOffTime) then) =
      _$SubscriptionPaymentCutOffTimeCopyWithImpl<$Res,
          SubscriptionPaymentCutOffTime>;
  @useResult
  $Res call({String time, String day});
}

/// @nodoc
class _$SubscriptionPaymentCutOffTimeCopyWithImpl<$Res,
        $Val extends SubscriptionPaymentCutOffTime>
    implements $SubscriptionPaymentCutOffTimeCopyWith<$Res> {
  _$SubscriptionPaymentCutOffTimeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionPaymentCutOffTime
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? day = null,
  }) {
    return _then(_value.copyWith(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionPaymentCutOffTimeImplCopyWith<$Res>
    implements $SubscriptionPaymentCutOffTimeCopyWith<$Res> {
  factory _$$SubscriptionPaymentCutOffTimeImplCopyWith(
          _$SubscriptionPaymentCutOffTimeImpl value,
          $Res Function(_$SubscriptionPaymentCutOffTimeImpl) then) =
      __$$SubscriptionPaymentCutOffTimeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String time, String day});
}

/// @nodoc
class __$$SubscriptionPaymentCutOffTimeImplCopyWithImpl<$Res>
    extends _$SubscriptionPaymentCutOffTimeCopyWithImpl<$Res,
        _$SubscriptionPaymentCutOffTimeImpl>
    implements _$$SubscriptionPaymentCutOffTimeImplCopyWith<$Res> {
  __$$SubscriptionPaymentCutOffTimeImplCopyWithImpl(
      _$SubscriptionPaymentCutOffTimeImpl _value,
      $Res Function(_$SubscriptionPaymentCutOffTimeImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionPaymentCutOffTime
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? day = null,
  }) {
    return _then(_$SubscriptionPaymentCutOffTimeImpl(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionPaymentCutOffTimeImpl
    implements _SubscriptionPaymentCutOffTime {
  const _$SubscriptionPaymentCutOffTimeImpl(
      {required this.time, required this.day});

  factory _$SubscriptionPaymentCutOffTimeImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SubscriptionPaymentCutOffTimeImplFromJson(json);

  @override
  final String time;
  @override
  final String day;

  @override
  String toString() {
    return 'SubscriptionPaymentCutOffTime(time: $time, day: $day)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionPaymentCutOffTimeImpl &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.day, day) || other.day == day));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, time, day);

  /// Create a copy of SubscriptionPaymentCutOffTime
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionPaymentCutOffTimeImplCopyWith<
          _$SubscriptionPaymentCutOffTimeImpl>
      get copyWith => __$$SubscriptionPaymentCutOffTimeImplCopyWithImpl<
          _$SubscriptionPaymentCutOffTimeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionPaymentCutOffTimeImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionPaymentCutOffTime
    implements SubscriptionPaymentCutOffTime {
  const factory _SubscriptionPaymentCutOffTime(
      {required final String time,
      required final String day}) = _$SubscriptionPaymentCutOffTimeImpl;

  factory _SubscriptionPaymentCutOffTime.fromJson(Map<String, dynamic> json) =
      _$SubscriptionPaymentCutOffTimeImpl.fromJson;

  @override
  String get time;
  @override
  String get day;

  /// Create a copy of SubscriptionPaymentCutOffTime
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionPaymentCutOffTimeImplCopyWith<
          _$SubscriptionPaymentCutOffTimeImpl>
      get copyWith => throw _privateConstructorUsedError;
}
