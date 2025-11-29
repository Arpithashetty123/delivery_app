import 'package:delivery/core/models/variation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_order_product.freezed.dart';
part 'confirm_order_product.g.dart';

@freezed
class ConfirmOrderProduct with _$ConfirmOrderProduct {
  const factory ConfirmOrderProduct({
    required String name,
    required List<String> categoryIds,
    List<String>? images,
    String? type,
    bool? veg,
    String? weightUnit,
    required int storeSetQuantity,
    required double price,
    double? discountPrice,
    double? storeSetPrice,
    double? storeSetDiscountPrice,
    Variation? variation,
  }) = _ConfirmOrderProduct;

  factory ConfirmOrderProduct.fromJson(Map<String, dynamic> json) =>
      _$ConfirmOrderProductFromJson(json);
  @override
  Map<String, dynamic> toJson() => super.toJson();
}
