// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderGroup _$OrderGroupFromJson(Map<String, dynamic> json) => OrderGroup(
      customer: Account.fromJson(json['customer'] as Map<String, dynamic>),
      orders: (json['orders'] as List<dynamic>)
          .map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList(),
      cashToBeCollected: json['cashToBeCollected'] as num?,
      walletBalance: json['walletBalance'] as num?,
      creditWalletBalance: json['creditWalletBalance'] as num?,
      walletAmount: json['walletAmount'] as num?,
      cashCollected: json['cashCollected'] as num?,
      walletDebited: json['walletDebited'] as num?,
    );

Map<String, dynamic> _$OrderGroupToJson(OrderGroup instance) =>
    <String, dynamic>{
      'customer': instance.customer,
      'orders': instance.orders,
      'cashToBeCollected': instance.cashToBeCollected,
      'walletBalance': instance.walletBalance,
      'creditWalletBalance': instance.creditWalletBalance,
      'walletAmount': instance.walletAmount,
      'cashCollected': instance.cashCollected,
      'walletDebited': instance.walletDebited,
    };
