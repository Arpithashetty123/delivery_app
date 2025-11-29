// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_group_update_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderGroupUpdateDataImpl _$$OrderGroupUpdateDataImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderGroupUpdateDataImpl(
      customerId: json['customerId'] as String,
      orders: (json['orders'] as List<dynamic>)
          .map((e) => OrderUpdateData.fromJson(e as Map<String, dynamic>))
          .toList(),
      cashCollected: json['cashCollected'] as bool?,
      walletUsed: json['walletUsed'] as bool?,
    );

Map<String, dynamic> _$$OrderGroupUpdateDataImplToJson(
        _$OrderGroupUpdateDataImpl instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'orders': instance.orders,
      'cashCollected': instance.cashCollected,
      'walletUsed': instance.walletUsed,
    };
