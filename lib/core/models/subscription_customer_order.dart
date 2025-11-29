import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_details.dart';

part 'subscription_customer_order.freezed.dart';
part 'subscription_customer_order.g.dart';

@freezed
class SubscriptionCustomerOrder with _$SubscriptionCustomerOrder {
  const factory SubscriptionCustomerOrder({
    required String subscriptionNumber,
    required int orderAmount,
    required int productQuantity,
    required ProductDetails productDetails,
  }) = _SubscriptionCustomerOrder;

  factory SubscriptionCustomerOrder.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCustomerOrderFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
