// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_delivery_route.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionDeliveryRouteImpl _$$SubscriptionDeliveryRouteImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionDeliveryRouteImpl(
      id: json['_id'] as String,
      storeId: json['storeId'] as String,
      name: json['name'] as String,
      pickupPoint: json['pickupPoint'] as String,
      deliveryPartnerAssigned: json['deliveryPartnerAssigned'] as bool,
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SubscriptionDeliveryRouteImplToJson(
        _$SubscriptionDeliveryRouteImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'storeId': instance.storeId,
      'name': instance.name,
      'pickupPoint': instance.pickupPoint,
      'deliveryPartnerAssigned': instance.deliveryPartnerAssigned,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
