// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_order_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionOrderDataImpl _$$SubscriptionOrderDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionOrderDataImpl(
      customerId: json['customerId'] as String,
      subscription: json['subscription'] as bool,
      orders: (json['orders'] as List<dynamic>)
          .map((e) =>
              SubscriptionOrderMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SubscriptionOrderDataImplToJson(
        _$SubscriptionOrderDataImpl instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'subscription': instance.subscription,
      'orders': instance.orders,
    };
