// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_product_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionProductDataImpl _$$SubscriptionProductDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionProductDataImpl(
      totalProductQuantity: (json['totalProductQuantity'] as num).toInt(),
      uniqueProducts: (json['uniqueProducts'] as List<dynamic>)
          .map((e) =>
              SubscriptionUniqueProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
      pickupPoints: SubscriptionPickupPoint.fromJson(
          json['pickupPoints'] as Map<String, dynamic>),
      deliveryRoutes: SubscriptionDeliveryRoute.fromJson(
          json['deliveryRoutes'] as Map<String, dynamic>),
      uniqueProductCount: (json['uniqueProductCount'] as num).toInt(),
      uniqueCustomerAddressCount:
          (json['uniqueCustomerAddressCount'] as num).toInt(),
    );

Map<String, dynamic> _$$SubscriptionProductDataImplToJson(
        _$SubscriptionProductDataImpl instance) =>
    <String, dynamic>{
      'totalProductQuantity': instance.totalProductQuantity,
      'uniqueProducts': instance.uniqueProducts,
      'pickupPoints': instance.pickupPoints,
      'deliveryRoutes': instance.deliveryRoutes,
      'uniqueProductCount': instance.uniqueProductCount,
      'uniqueCustomerAddressCount': instance.uniqueCustomerAddressCount,
    };
