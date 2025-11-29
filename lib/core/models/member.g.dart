// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MemberImpl _$$MemberImplFromJson(Map<String, dynamic> json) => _$MemberImpl(
      id: json['_id'] as String,
      storeId: json['storeId'] as String,
      uid: json['uid'] as String?,
      storeName: json['storeName'] as String?,
      roleName: json['roleName'] as String?,
      type: json['type'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      roleId: json['roleId'] as String?,
    );

Map<String, dynamic> _$$MemberImplToJson(_$MemberImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'storeId': instance.storeId,
      'uid': instance.uid,
      'storeName': instance.storeName,
      'roleName': instance.roleName,
      'type': instance.type,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'roleId': instance.roleId,
    };

_$LiveOrderIdsImpl _$$LiveOrderIdsImplFromJson(Map<String, dynamic> json) =>
    _$LiveOrderIdsImpl(
      orderIds:
          (json['orderIds'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$LiveOrderIdsImplToJson(_$LiveOrderIdsImpl instance) =>
    <String, dynamic>{
      'orderIds': instance.orderIds,
    };
