// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_update_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderUpdateDataImpl _$$OrderUpdateDataImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderUpdateDataImpl(
      id: json['id'] as String,
      deliveryId: json['deliveryId'] as String,
      status: $enumDecode(_$DeliveryStatusEnumMap, json['status']),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$$OrderUpdateDataImplToJson(
        _$OrderUpdateDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deliveryId': instance.deliveryId,
      'status': _$DeliveryStatusEnumMap[instance.status]!,
      'reason': instance.reason,
    };

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.assignedForDelivery: 'assignedForDelivery',
  DeliveryStatus.outForDelivery: 'outForDelivery',
  DeliveryStatus.delivered: 'delivered',
  DeliveryStatus.cancelled: 'cancelled',
  DeliveryStatus.rescheduled: 'rescheduled',
};
