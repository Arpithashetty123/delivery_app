// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_customer_order_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionCustomerOrderDataImpl
    _$$SubscriptionCustomerOrderDataImplFromJson(Map<String, dynamic> json) =>
        _$SubscriptionCustomerOrderDataImpl(
          orderId: json['orderId'] as String,
          number: json['number'] as String,
          subscriptionNumber: json['subscriptionNumber'] as String,
          orderAmount: json['orderAmount'] as num,
          productQuantity: json['productQuantity'] as num,
          flexiboxData: (json['flexiboxData'] as List<dynamic>?)
              ?.map((e) => FlexiboxData.fromJson(e as Map<String, dynamic>))
              .toList(),
          productDetails: SubscriptionCustomerOrderProductDetails.fromJson(
              json['productDetails'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$SubscriptionCustomerOrderDataImplToJson(
        _$SubscriptionCustomerOrderDataImpl instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'number': instance.number,
      'subscriptionNumber': instance.subscriptionNumber,
      'orderAmount': instance.orderAmount,
      'productQuantity': instance.productQuantity,
      'flexiboxData': instance.flexiboxData,
      'productDetails': instance.productDetails,
    };
