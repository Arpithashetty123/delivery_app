// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_customer_address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionCustomerAddressImpl _$$SubscriptionCustomerAddressImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionCustomerAddressImpl(
      id: json['_id'] as String,
      storeId: json['storeId'] as String,
      customerId: json['customerId'] as String,
      branchId: json['branchId'] as String?,
      name: json['name'] as String,
      email: json['email'] as String?,
      locality: json['locality'] as String?,
      landmark: json['landmark'] as String?,
      city: json['city'] as String,
      type: (json['type'] as List<dynamic>).map((e) => e as String).toList(),
      state: json['state'] as String,
      mobile: json['mobile'] as String,
      pincode: json['pincode'] as String,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
      address1: json['address1'] as String?,
      receiverMobileNumber: json['receiverMobileNumber'] as String?,
      receiverName: json['receiverName'] as String?,
      address2: json['address2'] as String?,
      blockId: json['blockId'] as String?,
    );

Map<String, dynamic> _$$SubscriptionCustomerAddressImplToJson(
        _$SubscriptionCustomerAddressImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'storeId': instance.storeId,
      'customerId': instance.customerId,
      'branchId': instance.branchId,
      'name': instance.name,
      'email': instance.email,
      'locality': instance.locality,
      'landmark': instance.landmark,
      'city': instance.city,
      'type': instance.type,
      'state': instance.state,
      'mobile': instance.mobile,
      'pincode': instance.pincode,
      'lat': instance.lat,
      'lng': instance.lng,
      'address1': instance.address1,
      'receiverMobileNumber': instance.receiverMobileNumber,
      'receiverName': instance.receiverName,
      'address2': instance.address2,
      'blockId': instance.blockId,
    };
