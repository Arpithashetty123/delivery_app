// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pickup_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PickupResponceDataImpl _$$PickupResponceDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PickupResponceDataImpl(
      productPicked: json['productPicked'] as bool,
      name: json['name'] as String,
      categoryIds: (json['categoryIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      type: json['type'] as String,
      veg: json['veg'] as bool?,
      weightUnit: json['weightUnit'] as String?,
      storeSetQuantity: (json['storeSetQuantity'] as num?)?.toInt(),
      productQuantity: json['productQuantity'] as num,
      price: (json['price'] as num).toInt(),
      discountPrice: (json['discountPrice'] as num?)?.toInt(),
      storeSetPrice: (json['storeSetPrice'] as num).toInt(),
      storeSetDiscountPrice: (json['storeSetDiscountPrice'] as num?)?.toInt(),
      variation: json['variation'] == null
          ? null
          : VariationMetaData.fromJson(
              json['variation'] as Map<String, dynamic>),
      flexiboxData: (json['flexiboxData'] as List<dynamic>?)
          ?.map((e) => FlexiboxData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PickupResponceDataImplToJson(
        _$PickupResponceDataImpl instance) =>
    <String, dynamic>{
      'productPicked': instance.productPicked,
      'name': instance.name,
      'categoryIds': instance.categoryIds,
      'images': instance.images,
      'type': instance.type,
      'veg': instance.veg,
      'weightUnit': instance.weightUnit,
      'storeSetQuantity': instance.storeSetQuantity,
      'productQuantity': instance.productQuantity,
      'price': instance.price,
      'discountPrice': instance.discountPrice,
      'storeSetPrice': instance.storeSetPrice,
      'storeSetDiscountPrice': instance.storeSetDiscountPrice,
      'variation': instance.variation,
      'flexiboxData': instance.flexiboxData,
    };

_$VariationMetaDataImpl _$$VariationMetaDataImplFromJson(
        Map<String, dynamic> json) =>
    _$VariationMetaDataImpl(
      id: json['_id'] as String,
      name: json['name'] as String,
      color: json['color'] as String?,
      style: json['style'] as String?,
      material: json['material'] as String?,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      shipping: json['shipping'] as String?,
      active: json['active'] as bool,
      size: json['size'] as String?,
      weight: json['weight'] as String?,
      createdBy: json['createdBy'] as String?,
      updatedBy: json['updatedBy'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
      ar: json['ar'] as String?,
    );

Map<String, dynamic> _$$VariationMetaDataImplToJson(
        _$VariationMetaDataImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'color': instance.color,
      'style': instance.style,
      'material': instance.material,
      'images': instance.images,
      'shipping': instance.shipping,
      'active': instance.active,
      'size': instance.size,
      'weight': instance.weight,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'ar': instance.ar,
    };
