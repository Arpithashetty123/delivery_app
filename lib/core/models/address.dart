import 'package:delivery/core/enums/address_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';
part 'address.g.dart';

@freezed
class Address with _$Address {
  factory Address({
    @JsonKey(name: '_id', includeFromJson: true, includeToJson: false)
    required String id,
    required String customerId,
    String? branchId,
    required List<AddressType> type,
    required String name,
    String? email,
    required String mobile,
    String? landmark,
    String? locality,
    required String city,
    required String state,
    required String pincode,
    String? lat,
    String? lng,
    String? address1,
    String? address2,
    String? receiverMobileNumber,
    String? receiverName,
  }) = _Address;

  factory Address.fromJson(Map<String, Object?> json) =>
      _$AddressFromJson(json['type'] is String
          ? {
              ...json,
              'type': [json['type']]
            }
          : json);
  @override
  Map<String, dynamic> toJson() => super.toJson();
}

extension AddressExtension on Address {
  String get formated {
    final formatedAddress = [
      if (address1 != null && address1!.isNotEmpty) address1,
      if (address2 != null && address2!.isNotEmpty) address2,
      if (locality != null && locality!.isNotEmpty) locality,
      if (landmark != null && landmark!.isNotEmpty) landmark,
      city,
      state,
      pincode
    ];
    return formatedAddress
        .where((formatedAddress) =>
            formatedAddress != null && formatedAddress.isNotEmpty)
        .join(', ');
  }
}
