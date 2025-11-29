import 'package:json_annotation/json_annotation.dart';
part 'order_item.g.dart';

@JsonSerializable()
class OrderItem {
  const OrderItem({
    required this.id,
    required this.image,
    required this.name,
    this.label,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);

  Map<String, dynamic> toJson() => _$OrderItemToJson(this);

  final String id;
  final String image;
  final String name;
  final String? label;
  final num quantity;
}
