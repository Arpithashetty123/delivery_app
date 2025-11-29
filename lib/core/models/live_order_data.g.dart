// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_order_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LiveOrderData _$LiveOrderDataFromJson(Map<String, dynamic> json) =>
    LiveOrderData(
      data: LiveOrderIds.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LiveOrderDataToJson(LiveOrderData instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
