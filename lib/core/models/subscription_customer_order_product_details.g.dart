// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_customer_order_product_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionCustomerOrderProductDetailsImpl
    _$$SubscriptionCustomerOrderProductDetailsImplFromJson(
            Map<String, dynamic> json) =>
        _$SubscriptionCustomerOrderProductDetailsImpl(
          name: json['name'] as String,
          images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
          type: json['type'] as String?,
          storeSetQuantity: json['storeSetQuantity'] as num?,
          price: json['price'] as num,
          discountPrice: json['discountPrice'] as num?,
          storeSetPrice: json['storeSetPrice'] as num?,
          storeSetDiscountPrice:
              (json['storeSetDiscountPrice'] as num?)?.toInt(),
          variation: json['variation'] as Map<String, dynamic>?,
        );

Map<String, dynamic> _$$SubscriptionCustomerOrderProductDetailsImplToJson(
        _$SubscriptionCustomerOrderProductDetailsImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'images': instance.images,
      'type': instance.type,
      'storeSetQuantity': instance.storeSetQuantity,
      'price': instance.price,
      'discountPrice': instance.discountPrice,
      'storeSetPrice': instance.storeSetPrice,
      'storeSetDiscountPrice': instance.storeSetDiscountPrice,
      'variation': instance.variation,
    };
