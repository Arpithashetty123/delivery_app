// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddressImpl _$$AddressImplFromJson(Map<String, dynamic> json) =>
    _$AddressImpl(
      id: json['_id'] as String,
      customerId: json['customerId'] as String,
      branchId: json['branchId'] as String?,
      type: (json['type'] as List<dynamic>)
          .map((e) => $enumDecode(_$AddressTypeEnumMap, e))
          .toList(),
      name: json['name'] as String,
      email: json['email'] as String?,
      mobile: json['mobile'] as String,
      landmark: json['landmark'] as String?,
      locality: json['locality'] as String?,
      city: json['city'] as String,
      state: json['state'] as String,
      pincode: json['pincode'] as String,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
      address1: json['address1'] as String?,
      address2: json['address2'] as String?,
      receiverMobileNumber: json['receiverMobileNumber'] as String?,
      receiverName: json['receiverName'] as String?,
    );

Map<String, dynamic> _$$AddressImplToJson(_$AddressImpl instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'branchId': instance.branchId,
      'type': instance.type.map((e) => _$AddressTypeEnumMap[e]!).toList(),
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
      'landmark': instance.landmark,
      'locality': instance.locality,
      'city': instance.city,
      'state': instance.state,
      'pincode': instance.pincode,
      'lat': instance.lat,
      'lng': instance.lng,
      'address1': instance.address1,
      'address2': instance.address2,
      'receiverMobileNumber': instance.receiverMobileNumber,
      'receiverName': instance.receiverName,
    };

const _$AddressTypeEnumMap = {
  AddressType.shipping: 'shipping',
  AddressType.billing: 'billing',
};
