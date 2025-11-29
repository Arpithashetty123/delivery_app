import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_order.freezed.dart';
part 'subscription_order.g.dart';

@freezed
class SubscriptionOrder with _$SubscriptionOrder {
  const factory SubscriptionOrder({
    required String orderId,
    bool? productPicked
  }) = _SubscriptionOrder;

  factory SubscriptionOrder.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionOrderFromJson(json);
}
