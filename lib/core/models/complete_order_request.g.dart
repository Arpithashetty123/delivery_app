// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompleteOrderRequestImpl _$$CompleteOrderRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CompleteOrderRequestImpl(
      orderId: json['orderId'] as String,
      storeId: json['storeId'] as String,
      partnerId: json['partnerId'] as String,
      deliveryId: json['deliveryId'] as String,
      customerId: json['customerId'] as String,
      paymentType: json['paymentType'] as String,
    );

Map<String, dynamic> _$$CompleteOrderRequestImplToJson(
        _$CompleteOrderRequestImpl instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'storeId': instance.storeId,
      'partnerId': instance.partnerId,
      'deliveryId': instance.deliveryId,
      'customerId': instance.customerId,
      'paymentType': instance.paymentType,
    };
