import 'package:delivery/core/models/subscription_item_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pickup_responce.freezed.dart';
part 'pickup_responce.g.dart';

@freezed
class PickupResponceData with _$PickupResponceData {
  const factory PickupResponceData({
    required bool productPicked,
    required String name,
    required List<String> categoryIds,
    required List<String> images,
    required String type,
    bool? veg,
    String? weightUnit,
    int? storeSetQuantity,
    required num productQuantity,
    required int price,
    int? discountPrice,
    required int storeSetPrice,
    int? storeSetDiscountPrice,
    VariationMetaData? variation,
    List<FlexiboxData>? flexiboxData,

  }) = _PickupResponceData;

  factory PickupResponceData.fromJson(Map<String, dynamic> json) =>
      _$PickupResponceDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}

@freezed
class VariationMetaData with _$VariationMetaData {
  const factory VariationMetaData({
    @JsonKey(name: '_id') required String id,
    required String name,
    String? color,
    String? style,
    String? material,
    required List<String> images,
    String? shipping,
    required bool active,
    String? size,
    String? weight,
    String? createdBy,
    String? updatedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? ar,
  }) = _VariationMetaData;

  factory VariationMetaData.fromJson(Map<String, dynamic> json) =>
      _$VariationMetaDataFromJson(json);
}
