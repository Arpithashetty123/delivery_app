import 'package:freezed_annotation/freezed_annotation.dart';

import 'subscription_delivery_route.dart';
import 'subscription_pickup_point.dart';
import 'subscription_unique_product.dart';

part 'subscription_product_data.freezed.dart';
part 'subscription_product_data.g.dart';

@freezed
class SubscriptionProductData with _$SubscriptionProductData {
  const factory SubscriptionProductData({
    required int totalProductQuantity,
    required List<SubscriptionUniqueProduct> uniqueProducts,
    required SubscriptionPickupPoint pickupPoints,
    required SubscriptionDeliveryRoute deliveryRoutes,
    required int uniqueProductCount,
    required int uniqueCustomerAddressCount,
  }) = _SubscriptionProductData;

  factory SubscriptionProductData.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionProductDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
