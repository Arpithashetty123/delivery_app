import 'package:delivery/core/models/subscription_customer_order_product_details.dart';
import 'package:delivery/core/models/subscription_item_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_customer_order_data.freezed.dart';
part 'subscription_customer_order_data.g.dart';

@freezed
class SubscriptionCustomerOrderData with _$SubscriptionCustomerOrderData {
  const factory SubscriptionCustomerOrderData(
          {required String orderId,
          required String number,
          required String subscriptionNumber,
          required num orderAmount,
          required num productQuantity,
          List<FlexiboxData>? flexiboxData,
          required SubscriptionCustomerOrderProductDetails productDetails}) =
      _SubscriptionCustomerOrderData;

  factory SubscriptionCustomerOrderData.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCustomerOrderDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
