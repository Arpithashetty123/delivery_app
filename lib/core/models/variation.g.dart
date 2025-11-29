// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VariationImpl _$$VariationImplFromJson(Map<String, dynamic> json) =>
    _$VariationImpl(
      id: json['_id'] as String,
      name: json['name'] as String,
      color: json['color'] as String?,
      size: json['size'] as String?,
      style: json['style'] as String?,
      parent: json['parent'] as String?,
      material: json['material'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      weight: json['weight'] as String?,
      batchId: json['batchId'] as String,
      price: json['price'] as num,
      discountPrice: json['discountPrice'] as num?,
      inStock: json['inStock'] as bool?,
      active: json['active'] as bool?,
      storeSetPrice: json['storeSetPrice'] as num,
      storeSetDiscountPrice: json['storeSetDiscountPrice'] as num?,
    );

Map<String, dynamic> _$$VariationImplToJson(_$VariationImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'color': instance.color,
      'size': instance.size,
      'style': instance.style,
      'parent': instance.parent,
      'material': instance.material,
      'images': instance.images,
      'weight': instance.weight,
      'batchId': instance.batchId,
      'price': instance.price,
      'discountPrice': instance.discountPrice,
      'inStock': instance.inStock,
      'active': instance.active,
      'storeSetPrice': instance.storeSetPrice,
      'storeSetDiscountPrice': instance.storeSetDiscountPrice,
    };
