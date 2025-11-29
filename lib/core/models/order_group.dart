import 'package:delivery/core/models/account.dart';
import 'package:delivery/core/models/order.dart';
import 'package:json_annotation/json_annotation.dart';
part 'order_group.g.dart';

@JsonSerializable()
class OrderGroup {
  const OrderGroup({
    required this.customer,
    required this.orders,
    required this.cashToBeCollected,
    required this.walletBalance,
    required this.creditWalletBalance,
    required this.walletAmount,
    required this.cashCollected,
    required this.walletDebited,
  });

  factory OrderGroup.fromJson(Map<String, dynamic> json) =>
      _$OrderGroupFromJson(json);

  Map<String, dynamic> toJson() => _$OrderGroupToJson(this);

  final Account customer;
  final List<Order> orders;
  final num? cashToBeCollected;
  final num? walletBalance;
  final num? creditWalletBalance;
  final num? walletAmount;
  final num? cashCollected;
  final num? walletDebited;
}

    // "walletBalance": num?,
    // "creditWalletBalance": num? ,
    // "walletAmount": num?,