// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationImpl _$$LocationImplFromJson(Map<String, dynamic> json) =>
    _$LocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$$LocationImplToJson(_$LocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_$OrderLocationImpl _$$OrderLocationImplFromJson(Map<String, dynamic> json) =>
    _$OrderLocationImpl(
      storeId: json['storeId'] as String,
      userId: json['userId'] as String,
      orderIds: (json['orderIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      startLocation: json['startLocation'] == null
          ? null
          : Location.fromJson(json['startLocation'] as Map<String, dynamic>),
      currentLocation: json['currentLocation'] == null
          ? null
          : Location.fromJson(json['currentLocation'] as Map<String, dynamic>),
      endLocation: json['endLocation'] == null
          ? null
          : Location.fromJson(json['endLocation'] as Map<String, dynamic>),
      speed: (json['speed'] as num?)?.toDouble(),
      heading: (json['bearing'] as num?)?.toDouble(),
      timestamp: (json['timestamp'] as num?)?.toDouble(),
      cancelledMessage: json['cancelledMessage'] as String?,
    );

Map<String, dynamic> _$$OrderLocationImplToJson(_$OrderLocationImpl instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'userId': instance.userId,
      'orderIds': instance.orderIds,
      'startLocation': instance.startLocation,
      'currentLocation': instance.currentLocation,
      'endLocation': instance.endLocation,
      'speed': instance.speed,
      'bearing': instance.heading,
      'timestamp': instance.timestamp,
      'cancelledMessage': instance.cancelledMessage,
    };

_$VerifyDeliveryOtpImpl _$$VerifyDeliveryOtpImplFromJson(
        Map<String, dynamic> json) =>
    _$VerifyDeliveryOtpImpl(
      identity: json['identity'] as String,
      countryCode: json['countryCode'] as String,
      otp: json['otp'] as String,
    );

Map<String, dynamic> _$$VerifyDeliveryOtpImplToJson(
        _$VerifyDeliveryOtpImpl instance) =>
    <String, dynamic>{
      'identity': instance.identity,
      'countryCode': instance.countryCode,
      'otp': instance.otp,
    };
