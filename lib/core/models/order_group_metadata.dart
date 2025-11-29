import 'package:delivery/core/models/order_metadata.dart';
import 'package:json_annotation/json_annotation.dart';
part 'order_group_metadata.g.dart';

@JsonSerializable()
class OrderGroupMetadata {
  const OrderGroupMetadata({
    required this.customerId,
     this.customerName,
    required this.orders,
  });

  factory OrderGroupMetadata.fromJson(Map<String, dynamic> json) =>
      _$OrderGroupMetadataFromJson(json);

  Map<String, dynamic> toJson() => _$OrderGroupMetadataToJson(this);

  final String customerId;
  final String? customerName;
  final List<OrderMetadata> orders;
}
