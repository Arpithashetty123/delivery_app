import 'package:delivery/core/models/customer_data.dart';
import 'package:delivery/core/models/subscription_customer_address.dart';
import 'package:delivery/core/models/subscription_customer_order_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_customer_data.freezed.dart';
part 'subscription_customer_data.g.dart';

@freezed
class SubscriptionCustomerData with _$SubscriptionCustomerData {
  const factory SubscriptionCustomerData({
    required num totalProductQuantity,
    required List<SubscriptionCustomerOrderData> orders,
    required CustomerData customerData,
    required SubscriptionCustomerAddress customerAddress,
    required num subscriptionDeliveryPriorityIndex,
  }) = _SubscriptionCustomerData;

  factory SubscriptionCustomerData.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCustomerDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
