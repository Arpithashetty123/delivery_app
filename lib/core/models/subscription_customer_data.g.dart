// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_customer_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionCustomerDataImpl _$$SubscriptionCustomerDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionCustomerDataImpl(
      totalProductQuantity: json['totalProductQuantity'] as num,
      orders: (json['orders'] as List<dynamic>)
          .map((e) =>
              SubscriptionCustomerOrderData.fromJson(e as Map<String, dynamic>))
          .toList(),
      customerData:
          CustomerData.fromJson(json['customerData'] as Map<String, dynamic>),
      customerAddress: SubscriptionCustomerAddress.fromJson(
          json['customerAddress'] as Map<String, dynamic>),
      subscriptionDeliveryPriorityIndex:
          json['subscriptionDeliveryPriorityIndex'] as num,
    );

Map<String, dynamic> _$$SubscriptionCustomerDataImplToJson(
        _$SubscriptionCustomerDataImpl instance) =>
    <String, dynamic>{
      'totalProductQuantity': instance.totalProductQuantity,
      'orders': instance.orders,
      'customerData': instance.customerData,
      'customerAddress': instance.customerAddress,
      'subscriptionDeliveryPriorityIndex':
          instance.subscriptionDeliveryPriorityIndex,
    };
