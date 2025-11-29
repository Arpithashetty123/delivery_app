import 'package:freezed_annotation/freezed_annotation.dart';

part 'variation.freezed.dart';
part 'variation.g.dart';

@freezed
class Variation with _$Variation {
  factory Variation(
      {@JsonKey(name: "_id") required String id,
      required String name,
      String? color,
      String? size,
      String? style,
      String? parent,
      String? material,
      List<String>? images,
      String? weight,
      // Batch? batch,
      required String batchId,
      required num price,
      num? discountPrice,
      bool? inStock,
      bool? active,
      required num storeSetPrice,
      num? storeSetDiscountPrice}) = _Variation;

  factory Variation.fromJson(Map<String, Object?> json) =>
      _$VariationFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
