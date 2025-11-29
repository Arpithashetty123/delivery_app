// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_refresh_token_success_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthRefreshTokenSuccessResponse _$AuthRefreshTokenSuccessResponseFromJson(
        Map<String, dynamic> json) =>
    AuthRefreshTokenSuccessResponse(
      token: json['token'] as String,
      refreshToken: json['refreshToken'] as String?,
    );

Map<String, dynamic> _$AuthRefreshTokenSuccessResponseToJson(
        AuthRefreshTokenSuccessResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
      'refreshToken': instance.refreshToken,
    };
