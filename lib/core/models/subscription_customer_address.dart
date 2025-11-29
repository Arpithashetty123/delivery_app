import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_customer_address.freezed.dart';
part 'subscription_customer_address.g.dart';

@freezed
class SubscriptionCustomerAddress with _$SubscriptionCustomerAddress {
  const factory SubscriptionCustomerAddress({
    @JsonKey(name: '_id') required String id,
    required String storeId,
    required String customerId,
    String? branchId,
    required String name,
    String? email,
    String? locality,
    String? landmark,
    required String city,
    required List<String> type,
    required String state,
    required String mobile,
    required String pincode,
    String? lat,
    String? lng,
    String? address1,
    String? receiverMobileNumber,
    String? receiverName,
    String? address2,
    String? blockId,
  }) = _SubscriptionCustomerAddress;

  factory SubscriptionCustomerAddress.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCustomerAddressFromJson(json);
}

extension AddressExtension on SubscriptionCustomerAddress {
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
