// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderSummary _$OrderSummaryFromJson(Map<String, dynamic> json) => OrderSummary(
      pending: (json['pending'] as num).toInt(),
      assigned: (json['assigned'] as num).toInt(),
      outForDelivery: (json['outForDelivery'] as num).toInt(),
      completed: (json['completed'] as num).toInt(),
      delivered: (json['delivered'] as num).toInt(),
      cancelled: (json['cancelled'] as num).toInt(),
      cashInHand: json['cashInHand'] as num,
      bottleInHand: json['bottleInHand'] as num,
    );

Map<String, dynamic> _$OrderSummaryToJson(OrderSummary instance) =>
    <String, dynamic>{
      'pending': instance.pending,
      'assigned': instance.assigned,
      'outForDelivery': instance.outForDelivery,
      'completed': instance.completed,
      'delivered': instance.delivered,
      'cancelled': instance.cancelled,
      'cashInHand': instance.cashInHand,
      'bottleInHand': instance.bottleInHand,
    };
