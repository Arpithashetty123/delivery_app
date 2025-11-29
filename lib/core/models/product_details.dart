import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_details.freezed.dart';
part 'product_details.g.dart';

@freezed
class ProductDetails with _$ProductDetails {
  const factory ProductDetails({
    required String id,
    required String storeId,
    required String name,
    required List<String> categoryIds,
    required List<String> images,
    required String type,
    required int max,
    required int min,
    required int incrementValue,
    required int storeSetQuantity,
    required List<Description> descriptions,
  }) = _ProductDetails;

  factory ProductDetails.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}

@freezed
class Description with _$Description {
  const factory Description({
    required String name,
    required String value,
  }) = _Description;

  factory Description.fromJson(Map<String, dynamic> json) =>
      _$DescriptionFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
