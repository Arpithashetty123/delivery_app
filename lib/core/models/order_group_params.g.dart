// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_group_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderGroupParamsImpl _$$OrderGroupParamsImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderGroupParamsImpl(
      customerId: json['customerId'] as String,
      orders: (json['orders'] as List<dynamic>)
          .map((e) => OrderParams.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$OrderGroupParamsImplToJson(
        _$OrderGroupParamsImpl instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'orders': instance.orders,
    };
