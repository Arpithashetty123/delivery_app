// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneAuthResponse _$PhoneAuthResponseFromJson(Map<String, dynamic> json) =>
    PhoneAuthResponse(
      message: json['message'] as String,
      hash: json['hash'] as String?,
    );

Map<String, dynamic> _$PhoneAuthResponseToJson(PhoneAuthResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'hash': instance.hash,
    };
