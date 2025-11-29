// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderMetadata _$OrderMetadataFromJson(Map<String, dynamic> json) =>
    OrderMetadata(
      id: json['id'] as String,
      number: json['number'] as String,
      paymentType: json['paymentType'] as String,
      formattedAddress: json['formattedAddress'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      deliveryAt: DateTime.parse(json['deliveryAt'] as String),
      deliveryId: json['deliveryId'] as String?,
      deliveryType:
          $enumDecodeNullable(_$DeliveryTypeEnumMap, json['deliveryType']),
    );

Map<String, dynamic> _$OrderMetadataToJson(OrderMetadata instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'paymentType': instance.paymentType,
      'formattedAddress': instance.formattedAddress,
      'createdAt': instance.createdAt.toIso8601String(),
      'deliveryAt': instance.deliveryAt.toIso8601String(),
      'deliveryId': instance.deliveryId,
      'deliveryType': _$DeliveryTypeEnumMap[instance.deliveryType],
    };

const _$DeliveryTypeEnumMap = {
  DeliveryType.express: 'express',
  DeliveryType.scheduled: 'scheduled',
  DeliveryType.standard: 'standard',
  DeliveryType.prebooking: 'prebooking',
  DeliveryType.scheduledPickup: 'scheduledPickup',
  DeliveryType.unknown: 'unknown',
};
