// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_unique_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionUniqueProductImpl _$$SubscriptionUniqueProductImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionUniqueProductImpl(
      productId: json['productId'] as String,
      batchId: json['batchId'] as String,
      totalQuantity: (json['totalQuantity'] as num).toInt(),
      itemData: SubscriptionItemData.fromJson(
          json['itemData'] as Map<String, dynamic>),
      orders: (json['orders'] as List<dynamic>?)
          ?.map((e) => SubscriptionOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      variation: json['variation'] == null
          ? null
          : VariationMetaData.fromJson(
              json['variation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SubscriptionUniqueProductImplToJson(
        _$SubscriptionUniqueProductImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'batchId': instance.batchId,
      'totalQuantity': instance.totalQuantity,
      'itemData': instance.itemData,
      'orders': instance.orders,
      'variation': instance.variation,
    };
