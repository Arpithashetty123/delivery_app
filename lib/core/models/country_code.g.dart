// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CountryCodeDataImpl _$$CountryCodeDataImplFromJson(
        Map<String, dynamic> json) =>
    _$CountryCodeDataImpl(
      code: json['code'] as String,
      country: json['country'] as String,
      currency: json['currency'] as String,
      timezone: json['timezone'] as String,
      phoneCode: json['phoneCode'] as String,
      phoneNumLength: (json['phoneNumLength'] as num).toInt(),
      flag: json['flag'] as String,
    );

Map<String, dynamic> _$$CountryCodeDataImplToJson(
        _$CountryCodeDataImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'country': instance.country,
      'currency': instance.currency,
      'timezone': instance.timezone,
      'phoneCode': instance.phoneCode,
      'phoneNumLength': instance.phoneNumLength,
      'flag': instance.flag,
    };
