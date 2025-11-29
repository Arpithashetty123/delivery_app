// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_group_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderGroupMetadata _$OrderGroupMetadataFromJson(Map<String, dynamic> json) =>
    OrderGroupMetadata(
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String?,
      orders: (json['orders'] as List<dynamic>)
          .map((e) => OrderMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderGroupMetadataToJson(OrderGroupMetadata instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'orders': instance.orders,
    };
