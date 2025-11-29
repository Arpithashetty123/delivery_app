// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionScheduleImpl _$$SubscriptionScheduleImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionScheduleImpl(
      id: json['_id'] as String,
      storeId: json['storeId'] as String?,
      name: json['name'] as String,
      deliveryTime: json['deliveryTime'] as String,
      orderGenerateTime: SubscriptionOrderGenerateTime.fromJson(
          json['orderGenerateTime'] as Map<String, dynamic>),
      paymentCutOffTime: SubscriptionPaymentCutOffTime.fromJson(
          json['paymentCutOffTime'] as Map<String, dynamic>),
      deliveryPartnerAssigned: json['deliveryPartnerAssigned'] as bool?,
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SubscriptionScheduleImplToJson(
        _$SubscriptionScheduleImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'storeId': instance.storeId,
      'name': instance.name,
      'deliveryTime': instance.deliveryTime,
      'orderGenerateTime': instance.orderGenerateTime,
      'paymentCutOffTime': instance.paymentCutOffTime,
      'deliveryPartnerAssigned': instance.deliveryPartnerAssigned,
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
