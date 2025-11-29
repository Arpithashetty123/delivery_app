import 'package:json_annotation/json_annotation.dart';

part 'order_summary.g.dart';

@JsonSerializable()
class OrderSummary {
  const OrderSummary({
    required this.pending,
    required this.assigned,
    required this.outForDelivery,
    required this.completed,
    required this.delivered,
    required this.cancelled,
    required this.cashInHand,
    required this.bottleInHand,
  });

  factory OrderSummary.fromJson(Map<String, dynamic> json) =>
      _$OrderSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$OrderSummaryToJson(this);

  final int pending;
  final int assigned;
  final int outForDelivery;
  final int completed;
  final int delivered;
  final int cancelled;
  final num cashInHand;
  final num bottleInHand;
}
