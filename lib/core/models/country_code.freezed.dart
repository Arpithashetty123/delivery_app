// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CountryCodeData _$CountryCodeDataFromJson(Map<String, dynamic> json) {
  return _CountryCodeData.fromJson(json);
}

/// @nodoc
mixin _$CountryCodeData {
  String get code => throw _privateConstructorUsedError;
  String get country => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get timezone => throw _privateConstructorUsedError;
  String get phoneCode => throw _privateConstructorUsedError;
  int get phoneNumLength => throw _privateConstructorUsedError;
  String get flag => throw _privateConstructorUsedError;

  /// Serializes this CountryCodeData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CountryCodeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CountryCodeDataCopyWith<CountryCodeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountryCodeDataCopyWith<$Res> {
  factory $CountryCodeDataCopyWith(
          CountryCodeData value, $Res Function(CountryCodeData) then) =
      _$CountryCodeDataCopyWithImpl<$Res, CountryCodeData>;
  @useResult
  $Res call(
      {String code,
      String country,
      String currency,
      String timezone,
      String phoneCode,
      int phoneNumLength,
      String flag});
}

/// @nodoc
class _$CountryCodeDataCopyWithImpl<$Res, $Val extends CountryCodeData>
    implements $CountryCodeDataCopyWith<$Res> {
  _$CountryCodeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CountryCodeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? country = null,
    Object? currency = null,
    Object? timezone = null,
    Object? phoneCode = null,
    Object? phoneNumLength = null,
    Object? flag = null,
  }) {
    return _then(_value.copyWith(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      phoneCode: null == phoneCode
          ? _value.phoneCode
          : phoneCode // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumLength: null == phoneNumLength
          ? _value.phoneNumLength
          : phoneNumLength // ignore: cast_nullable_to_non_nullable
              as int,
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CountryCodeDataImplCopyWith<$Res>
    implements $CountryCodeDataCopyWith<$Res> {
  factory _$$CountryCodeDataImplCopyWith(_$CountryCodeDataImpl value,
          $Res Function(_$CountryCodeDataImpl) then) =
      __$$CountryCodeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String code,
      String country,
      String currency,
      String timezone,
      String phoneCode,
      int phoneNumLength,
      String flag});
}

/// @nodoc
class __$$CountryCodeDataImplCopyWithImpl<$Res>
    extends _$CountryCodeDataCopyWithImpl<$Res, _$CountryCodeDataImpl>
    implements _$$CountryCodeDataImplCopyWith<$Res> {
  __$$CountryCodeDataImplCopyWithImpl(
      _$CountryCodeDataImpl _value, $Res Function(_$CountryCodeDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of CountryCodeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? country = null,
    Object? currency = null,
    Object? timezone = null,
    Object? phoneCode = null,
    Object? phoneNumLength = null,
    Object? flag = null,
  }) {
    return _then(_$CountryCodeDataImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      phoneCode: null == phoneCode
          ? _value.phoneCode
          : phoneCode // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumLength: null == phoneNumLength
          ? _value.phoneNumLength
          : phoneNumLength // ignore: cast_nullable_to_non_nullable
              as int,
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CountryCodeDataImpl implements _CountryCodeData {
  const _$CountryCodeDataImpl(
      {required this.code,
      required this.country,
      required this.currency,
      required this.timezone,
      required this.phoneCode,
      required this.phoneNumLength,
      required this.flag});

  factory _$CountryCodeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CountryCodeDataImplFromJson(json);

  @override
  final String code;
  @override
  final String country;
  @override
  final String currency;
  @override
  final String timezone;
  @override
  final String phoneCode;
  @override
  final int phoneNumLength;
  @override
  final String flag;

  @override
  String toString() {
    return 'CountryCodeData(code: $code, country: $country, currency: $currency, timezone: $timezone, phoneCode: $phoneCode, phoneNumLength: $phoneNumLength, flag: $flag)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CountryCodeDataImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.phoneCode, phoneCode) ||
                other.phoneCode == phoneCode) &&
            (identical(other.phoneNumLength, phoneNumLength) ||
                other.phoneNumLength == phoneNumLength) &&
            (identical(other.flag, flag) || other.flag == flag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, country, currency,
      timezone, phoneCode, phoneNumLength, flag);

  /// Create a copy of CountryCodeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CountryCodeDataImplCopyWith<_$CountryCodeDataImpl> get copyWith =>
      __$$CountryCodeDataImplCopyWithImpl<_$CountryCodeDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CountryCodeDataImplToJson(
      this,
    );
  }
}

abstract class _CountryCodeData implements CountryCodeData {
  const factory _CountryCodeData(
      {required final String code,
      required final String country,
      required final String currency,
      required final String timezone,
      required final String phoneCode,
      required final int phoneNumLength,
      required final String flag}) = _$CountryCodeDataImpl;

  factory _CountryCodeData.fromJson(Map<String, dynamic> json) =
      _$CountryCodeDataImpl.fromJson;

  @override
  String get code;
  @override
  String get country;
  @override
  String get currency;
  @override
  String get timezone;
  @override
  String get phoneCode;
  @override
  int get phoneNumLength;
  @override
  String get flag;

  /// Create a copy of CountryCodeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CountryCodeDataImplCopyWith<_$CountryCodeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
