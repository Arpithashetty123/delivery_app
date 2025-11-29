import 'package:delivery/core/models/subscription_order_metadata.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_order_data.freezed.dart';
part 'subscription_order_data.g.dart';

@freezed
class SubscriptionOrderData with _$SubscriptionOrderData {
  const factory SubscriptionOrderData({
    required String customerId,
    required bool subscription,
    required List<SubscriptionOrderMetadata> orders,
  }) = _SubscriptionOrderData;

  factory SubscriptionOrderData.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionOrderDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
