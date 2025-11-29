// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_item_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionItemDataImpl _$$SubscriptionItemDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionItemDataImpl(
      name: json['name'] as String,
      categoryIds: (json['categoryIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      type: json['type'] as String,
      veg: json['veg'],
      weightUnit: json['weightUnit'],
      storeSetQuantity: (json['storeSetQuantity'] as num?)?.toInt(),
      price: (json['price'] as num?)?.toInt(),
      discountPrice: (json['discountPrice'] as num?)?.toInt(),
      storeSetPrice: (json['storeSetPrice'] as num?)?.toInt(),
      storeSetDiscountPrice: json['storeSetDiscountPrice'],
      flexiboxData: (json['flexiboxData'] as List<dynamic>?)
          ?.map((e) => FlexiboxData.fromJson(e as Map<String, dynamic>))
          .toList(),
      variation: json['variation'] == null
          ? null
          : VariationMetaData.fromJson(
              json['variation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SubscriptionItemDataImplToJson(
        _$SubscriptionItemDataImpl instance) =>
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
      'flexiboxData': instance.flexiboxData,
      'variation': instance.variation,
    };

_$FlexiboxDataImpl _$$FlexiboxDataImplFromJson(Map<String, dynamic> json) =>
    _$FlexiboxDataImpl(
      productId: json['productId'] as String,
      variationId: json['variationId'] as String?,
      productName: json['productName'] as String,
      image: (json['image'] as List<dynamic>).map((e) => e as String).toList(),
      productQuantity: json['productQuantity'] as num?,
      variation: json['variation'] == null
          ? null
          : Variationdata.fromJson(json['variation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$FlexiboxDataImplToJson(_$FlexiboxDataImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'variationId': instance.variationId,
      'productName': instance.productName,
      'image': instance.image,
      'productQuantity': instance.productQuantity,
      'variation': instance.variation,
    };

_$VariationdataImpl _$$VariationdataImplFromJson(Map<String, dynamic> json) =>
    _$VariationdataImpl(
      id: json['_id'] as String,
      name: json['name'] as String,
      image:
          (json['image'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$VariationdataImplToJson(_$VariationdataImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };
