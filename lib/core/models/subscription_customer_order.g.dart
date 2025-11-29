// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_customer_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionCustomerOrderImpl _$$SubscriptionCustomerOrderImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionCustomerOrderImpl(
      subscriptionNumber: json['subscriptionNumber'] as String,
      orderAmount: (json['orderAmount'] as num).toInt(),
      productQuantity: (json['productQuantity'] as num).toInt(),
      productDetails: ProductDetails.fromJson(
          json['productDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SubscriptionCustomerOrderImplToJson(
        _$SubscriptionCustomerOrderImpl instance) =>
    <String, dynamic>{
      'subscriptionNumber': instance.subscriptionNumber,
      'orderAmount': instance.orderAmount,
      'productQuantity': instance.productQuantity,
      'productDetails': instance.productDetails,
    };
