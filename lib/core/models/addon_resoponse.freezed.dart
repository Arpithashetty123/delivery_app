// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'addon_resoponse.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AddonResoponse _$AddonResoponseFromJson(Map<String, dynamic> json) {
  return _AddonResoponse.fromJson(json);
}

/// @nodoc
mixin _$AddonResoponse {
  String get storeId => throw _privateConstructorUsedError;
  bool get isLiveTrackingEnabled => throw _privateConstructorUsedError;
  bool get otpOnDelivery => throw _privateConstructorUsedError;

  /// Serializes this AddonResoponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AddonResoponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddonResoponseCopyWith<AddonResoponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddonResoponseCopyWith<$Res> {
  factory $AddonResoponseCopyWith(
          AddonResoponse value, $Res Function(AddonResoponse) then) =
      _$AddonResoponseCopyWithImpl<$Res, AddonResoponse>;
  @useResult
  $Res call({String storeId, bool isLiveTrackingEnabled, bool otpOnDelivery});
}

/// @nodoc
class _$AddonResoponseCopyWithImpl<$Res, $Val extends AddonResoponse>
    implements $AddonResoponseCopyWith<$Res> {
  _$AddonResoponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddonResoponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = null,
    Object? isLiveTrackingEnabled = null,
    Object? otpOnDelivery = null,
  }) {
    return _then(_value.copyWith(
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      isLiveTrackingEnabled: null == isLiveTrackingEnabled
          ? _value.isLiveTrackingEnabled
          : isLiveTrackingEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      otpOnDelivery: null == otpOnDelivery
          ? _value.otpOnDelivery
          : otpOnDelivery // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddonResoponseImplCopyWith<$Res>
    implements $AddonResoponseCopyWith<$Res> {
  factory _$$AddonResoponseImplCopyWith(_$AddonResoponseImpl value,
          $Res Function(_$AddonResoponseImpl) then) =
      __$$AddonResoponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String storeId, bool isLiveTrackingEnabled, bool otpOnDelivery});
}

/// @nodoc
class __$$AddonResoponseImplCopyWithImpl<$Res>
    extends _$AddonResoponseCopyWithImpl<$Res, _$AddonResoponseImpl>
    implements _$$AddonResoponseImplCopyWith<$Res> {
  __$$AddonResoponseImplCopyWithImpl(
      _$AddonResoponseImpl _value, $Res Function(_$AddonResoponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AddonResoponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeId = null,
    Object? isLiveTrackingEnabled = null,
    Object? otpOnDelivery = null,
  }) {
    return _then(_$AddonResoponseImpl(
      storeId: null == storeId
          ? _value.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as String,
      isLiveTrackingEnabled: null == isLiveTrackingEnabled
          ? _value.isLiveTrackingEnabled
          : isLiveTrackingEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      otpOnDelivery: null == otpOnDelivery
          ? _value.otpOnDelivery
          : otpOnDelivery // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddonResoponseImpl implements _AddonResoponse {
  const _$AddonResoponseImpl(
      {required this.storeId,
      required this.isLiveTrackingEnabled,
      required this.otpOnDelivery});

  factory _$AddonResoponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddonResoponseImplFromJson(json);

  @override
  final String storeId;
  @override
  final bool isLiveTrackingEnabled;
  @override
  final bool otpOnDelivery;

  @override
  String toString() {
    return 'AddonResoponse(storeId: $storeId, isLiveTrackingEnabled: $isLiveTrackingEnabled, otpOnDelivery: $otpOnDelivery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddonResoponseImpl &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.isLiveTrackingEnabled, isLiveTrackingEnabled) ||
                other.isLiveTrackingEnabled == isLiveTrackingEnabled) &&
            (identical(other.otpOnDelivery, otpOnDelivery) ||
                other.otpOnDelivery == otpOnDelivery));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, storeId, isLiveTrackingEnabled, otpOnDelivery);

  /// Create a copy of AddonResoponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddonResoponseImplCopyWith<_$AddonResoponseImpl> get copyWith =>
      __$$AddonResoponseImplCopyWithImpl<_$AddonResoponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddonResoponseImplToJson(
      this,
    );
  }
}

abstract class _AddonResoponse implements AddonResoponse {
  const factory _AddonResoponse(
      {required final String storeId,
      required final bool isLiveTrackingEnabled,
      required final bool otpOnDelivery}) = _$AddonResoponseImpl;

  factory _AddonResoponse.fromJson(Map<String, dynamic> json) =
      _$AddonResoponseImpl.fromJson;

  @override
  String get storeId;
  @override
  bool get isLiveTrackingEnabled;
  @override
  bool get otpOnDelivery;

  /// Create a copy of AddonResoponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddonResoponseImplCopyWith<_$AddonResoponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
