import 'package:delivery/core/enums/delivery_type.dart';
import 'package:json_annotation/json_annotation.dart';
part 'order_metadata.g.dart';

@JsonSerializable()
class OrderMetadata {
  OrderMetadata({
    required this.id,
    required this.number,
    required this.paymentType,
    required this.formattedAddress,
    required this.createdAt,
    required this.deliveryAt,
    this.deliveryId,
    this.deliveryType,
  });

  factory OrderMetadata.fromJson(Map<String, dynamic> json) =>
      _$OrderMetadataFromJson(json);

  Map<String, dynamic> toJson() => _$OrderMetadataToJson(this);

  final String id;
  final String number;
  final String paymentType;
  final String formattedAddress;
  final DateTime createdAt;
  final DateTime deliveryAt;
  String? deliveryId;
  DeliveryType? deliveryType;

  // String get formattedCreatedAt =>
  //     DateFormat('yyyy-MM-dd HH:mm:ss').format(createdAt);
  // String get formattedDeliveryAt =>
  //     DateFormat('yyyy-MM-dd HH:mm:ss').format(deliveryAt);
}
