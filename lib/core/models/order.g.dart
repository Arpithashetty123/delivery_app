// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
      id: json['id'] as String,
      deliveryId: json['deliveryId'] as String,
      number: json['number'] as String,
      deliveryNumber: json['deliveryNumber'] as String,
      paymentType: json['paymentType'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: $enumDecode(_$DeliveryStatusEnumMap, json['status']),
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
      notes: json['notes'] == null
          ? null
          : OrderNote.fromJson(json['notes'] as Map<String, dynamic>),
      deliveryAt: json['deliveryAt'] as String?,
      deliveryType:
          $enumDecodeNullable(_$DeliveryTypeEnumMap, json['deliveryType']),
    );

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
      'id': instance.id,
      'deliveryId': instance.deliveryId,
      'number': instance.number,
      'deliveryNumber': instance.deliveryNumber,
      'deliveryAt': instance.deliveryAt,
      'deliveryType': _$DeliveryTypeEnumMap[instance.deliveryType],
      'paymentType': instance.paymentType,
      'items': instance.items,
      'status': _$DeliveryStatusEnumMap[instance.status]!,
      'address': instance.address,
      'notes': instance.notes,
    };

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.assignedForDelivery: 'assignedForDelivery',
  DeliveryStatus.outForDelivery: 'outForDelivery',
  DeliveryStatus.delivered: 'delivered',
  DeliveryStatus.cancelled: 'cancelled',
  DeliveryStatus.rescheduled: 'rescheduled',
};

const _$DeliveryTypeEnumMap = {
  DeliveryType.express: 'express',
  DeliveryType.scheduled: 'scheduled',
  DeliveryType.standard: 'standard',
  DeliveryType.prebooking: 'prebooking',
  DeliveryType.scheduledPickup: 'scheduledPickup',
  DeliveryType.unknown: 'unknown',
};
