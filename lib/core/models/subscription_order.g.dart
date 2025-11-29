// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionOrderImpl _$$SubscriptionOrderImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionOrderImpl(
      orderId: json['orderId'] as String,
      productPicked: json['productPicked'] as bool?,
    );

Map<String, dynamic> _$$SubscriptionOrderImplToJson(
        _$SubscriptionOrderImpl instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'productPicked': instance.productPicked,
    };
