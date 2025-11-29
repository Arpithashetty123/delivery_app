// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_order_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConfirmOrderProductImpl _$$ConfirmOrderProductImplFromJson(
        Map<String, dynamic> json) =>
    _$ConfirmOrderProductImpl(
      name: json['name'] as String,
      categoryIds: (json['categoryIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      type: json['type'] as String?,
      veg: json['veg'] as bool?,
      weightUnit: json['weightUnit'] as String?,
      storeSetQuantity: (json['storeSetQuantity'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
      discountPrice: (json['discountPrice'] as num?)?.toDouble(),
      storeSetPrice: (json['storeSetPrice'] as num?)?.toDouble(),
      storeSetDiscountPrice:
          (json['storeSetDiscountPrice'] as num?)?.toDouble(),
      variation: json['variation'] == null
          ? null
          : Variation.fromJson(json['variation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ConfirmOrderProductImplToJson(
        _$ConfirmOrderProductImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'categoryIds': instance.categoryIds,
      'images': instance.images,
      'type': instance.type,
      'veg': instance.veg,
      'weightUnit': instance.weightUnit,
      'storeSetQuantity': instance.storeSetQuantity,
      'price': instance.price,
      'discountPrice': instance.discountPrice,
      'storeSetPrice': instance.storeSetPrice,
      'storeSetDiscountPrice': instance.storeSetDiscountPrice,
      'variation': instance.variation,
    };
