import 'package:delivery/core/models/pickup_responce.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'subscription_item_data.dart';
import 'subscription_order.dart';

part 'subscription_unique_product.freezed.dart';
part 'subscription_unique_product.g.dart';

@freezed
class SubscriptionUniqueProduct with _$SubscriptionUniqueProduct {
  const factory SubscriptionUniqueProduct({
    required String productId,
    required String batchId,
    required int totalQuantity,
    required SubscriptionItemData itemData,
    List<SubscriptionOrder>? orders,
    VariationMetaData? variation,
  }) = _SubscriptionUniqueProduct;

  factory SubscriptionUniqueProduct.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionUniqueProductFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
