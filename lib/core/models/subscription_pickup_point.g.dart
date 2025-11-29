// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_pickup_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionPickupPointImpl _$$SubscriptionPickupPointImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionPickupPointImpl(
      id: json['_id'] as String,
      storeId: json['storeId'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      coordinates: SubscriptionCoordinates.fromJson(
          json['coordinates'] as Map<String, dynamic>),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SubscriptionPickupPointImplToJson(
        _$SubscriptionPickupPointImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'storeId': instance.storeId,
      'name': instance.name,
      'address': instance.address,
      'coordinates': instance.coordinates,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      '__v': instance.v,
    };
