import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_customer_order_product_details.freezed.dart';
part 'subscription_customer_order_product_details.g.dart';

@freezed
class SubscriptionCustomerOrderProductDetails
    with _$SubscriptionCustomerOrderProductDetails {
  const factory SubscriptionCustomerOrderProductDetails({
    required String name,
    List<String>? images,
    String? type,
    num? storeSetQuantity,
    required num price,
    num? discountPrice,
    num? storeSetPrice,
    int? storeSetDiscountPrice,
    Map<String,dynamic>? variation,
  }) = _SubscriptionCustomerOrderProductDetails;

  factory SubscriptionCustomerOrderProductDetails.fromJson(
          Map<String, dynamic> json) =>
      _$SubscriptionCustomerOrderProductDetailsFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
