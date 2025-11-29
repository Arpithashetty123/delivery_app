// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderParamsImpl _$$OrderParamsImplFromJson(Map<String, dynamic> json) =>
    _$OrderParamsImpl(
      id: json['id'] as String,
      deliveryId: json['deliveryId'] as String,
      deliveryType:
          $enumDecodeNullable(_$DeliveryTypeEnumMap, json['deliveryType']),
      deliveryAt: json['deliveryAt'] as String?,
    );

Map<String, dynamic> _$$OrderParamsImplToJson(_$OrderParamsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deliveryId': instance.deliveryId,
      'deliveryType': _$DeliveryTypeEnumMap[instance.deliveryType],
      'deliveryAt': instance.deliveryAt,
    };

const _$DeliveryTypeEnumMap = {
  DeliveryType.express: 'express',
  DeliveryType.scheduled: 'scheduled',
  DeliveryType.standard: 'standard',
  DeliveryType.prebooking: 'prebooking',
  DeliveryType.scheduledPickup: 'scheduledPickup',
  DeliveryType.unknown: 'unknown',
};

_$OrderNoteImpl _$$OrderNoteImplFromJson(Map<String, dynamic> json) =>
    _$OrderNoteImpl(
      customerNote: json['customerNote'] as String?,
      orderInstructions: json['orderInstructions'] as String?,
      deliveryInstructions: json['deliveryInstructions'] as String?,
    );

Map<String, dynamic> _$$OrderNoteImplToJson(_$OrderNoteImpl instance) =>
    <String, dynamic>{
      'customerNote': instance.customerNote,
      'orderInstructions': instance.orderInstructions,
      'deliveryInstructions': instance.deliveryInstructions,
    };
