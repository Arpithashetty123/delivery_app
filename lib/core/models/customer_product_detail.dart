import 'package:freezed_annotation/freezed_annotation.dart';


part 'customer_product_detail.freezed.dart';
part 'customer_product_detail.g.dart';

@freezed
class CustomerProductDetails with _$CustomerProductDetails {
  const factory CustomerProductDetails({
    required String name,
    required List<String> images,
    required String type,
    String? veg,
    String? weightUnit,
    required num storeSetQuantity,
    required num price,
    required num discountPrice,
    required num storeSetPrice,
    int? storeSetDiscountPrice,
    dynamic variation,
  }) = _CustomerProductDetails;

  factory CustomerProductDetails.fromJson(Map<String, dynamic> json) =>
      _$CustomerProductDetailsFromJson(json);
}
