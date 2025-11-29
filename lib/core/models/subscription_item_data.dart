import 'package:delivery/core/models/pickup_responce.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_item_data.freezed.dart';
part 'subscription_item_data.g.dart';

@freezed
class SubscriptionItemData with _$SubscriptionItemData {
  const factory SubscriptionItemData({
    required String name,
    required List<String> categoryIds,
    required List<String> images,
    required String type,
    dynamic? veg,
    dynamic? weightUnit,
    int? storeSetQuantity,
    int? price,
    int? discountPrice,
    int? storeSetPrice,
    dynamic storeSetDiscountPrice,
    List<FlexiboxData>? flexiboxData,
    VariationMetaData? variation,

  }) = _SubscriptionItemData;

  factory SubscriptionItemData.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionItemDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}

@freezed
class FlexiboxData with _$FlexiboxData {
  const factory FlexiboxData({
    required String productId,
    String? variationId,
    required String productName,
    required List<String> image,
    num? productQuantity,
    Variationdata? variation,
  }) = _FlexiboxData;

  factory FlexiboxData.fromJson(Map<String, dynamic> json) =>
      _$FlexiboxDataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}

@freezed
class Variationdata with _$Variationdata {
  const factory Variationdata({
    @JsonKey(name: '_id') required String id,
    required String name,
    List<String>? image,
  }) = _Variationdata;

  factory Variationdata.fromJson(Map<String, dynamic> json) =>
      _$VariationdataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
