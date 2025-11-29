// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_success_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthSuccessResponseImpl _$$AuthSuccessResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AuthSuccessResponseImpl(
      user: Account.fromJson(json['user'] as Map<String, dynamic>),
      message: json['message'] as String?,
      token: json['token'] as String,
      refreshToken: json['refreshToken'] as String?,
      registeredSource: json['registeredSource'] as String?,
      isProfileExist: json['isProfileExist'] as bool? ?? false,
      isDetailsExists: json['isDetailsExists'] as bool? ?? false,
    );

Map<String, dynamic> _$$AuthSuccessResponseImplToJson(
        _$AuthSuccessResponseImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'message': instance.message,
      'token': instance.token,
      'refreshToken': instance.refreshToken,
      'registeredSource': instance.registeredSource,
      'isProfileExist': instance.isProfileExist,
      'isDetailsExists': instance.isDetailsExists,
    };
