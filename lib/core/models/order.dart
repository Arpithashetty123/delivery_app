import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/core/enums/delivery_type.dart';
import 'package:delivery/core/models/address.dart';
import 'package:delivery/core/models/order_item.dart';
import 'package:delivery/core/models/order_params.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order.g.dart';

@JsonSerializable()
class Order {
  const Order({
    required this.id,
    required this.deliveryId,
    required this.number,
    required this.deliveryNumber,
    required this.paymentType,
    required this.items,
    required this.status,
    required this.address,
    this.notes,
    this.deliveryAt,
    this.deliveryType,
  });

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  Map<String, dynamic> toJson() => _$OrderToJson(this);

  final String id;
  final String deliveryId;
  final String number;
  final String deliveryNumber;
  final String? deliveryAt;
  final DeliveryType? deliveryType;
  final String paymentType;
  final List<OrderItem> items;
  final DeliveryStatus status;
  final Address address;
  final  OrderNote? notes;
}

