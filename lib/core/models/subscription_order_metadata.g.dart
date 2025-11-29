// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_order_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionOrderMetadataImpl _$$SubscriptionOrderMetadataImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionOrderMetadataImpl(
      id: json['id'] as String,
      deliveryId: json['deliveryId'] as String?,
      status: json['status'] as String,
      partialDelivery: json['partialDelivery'] as bool,
      deliveredQuantity: json['deliveredQuantity'] as num?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$$SubscriptionOrderMetadataImplToJson(
        _$SubscriptionOrderMetadataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deliveryId': instance.deliveryId,
      'status': instance.status,
      'partialDelivery': instance.partialDelivery,
      'deliveredQuantity': instance.deliveredQuantity,
      'reason': instance.reason,
    };
