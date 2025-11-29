// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_product_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomerProductDetailsImpl _$$CustomerProductDetailsImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomerProductDetailsImpl(
      name: json['name'] as String,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      type: json['type'] as String,
      veg: json['veg'] as String?,
      weightUnit: json['weightUnit'] as String?,
      storeSetQuantity: json['storeSetQuantity'] as num,
      price: json['price'] as num,
      discountPrice: json['discountPrice'] as num,
      storeSetPrice: json['storeSetPrice'] as num,
      storeSetDiscountPrice: (json['storeSetDiscountPrice'] as num?)?.toInt(),
      variation: json['variation'],
    );

Map<String, dynamic> _$$CustomerProductDetailsImplToJson(
        _$CustomerProductDetailsImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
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
