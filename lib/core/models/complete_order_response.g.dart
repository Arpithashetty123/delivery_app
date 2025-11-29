// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_order_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompleteOrderResponseImpl _$$CompleteOrderResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$CompleteOrderResponseImpl(
      code: json['code'] as String,
      status: json['status'] as bool,
      path: json['path'] as String,
      statusCode: json['statusCode'] as String,
      data: CompleteOrderData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$CompleteOrderResponseImplToJson(
        _$CompleteOrderResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'path': instance.path,
      'statusCode': instance.statusCode,
      'data': instance.data,
      'message': instance.message,
    };

_$CompleteOrderDataImpl _$$CompleteOrderDataImplFromJson(
        Map<String, dynamic> json) =>
    _$CompleteOrderDataImpl(
      message: json['message'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$CompleteOrderDataImplToJson(
        _$CompleteOrderDataImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
    };
