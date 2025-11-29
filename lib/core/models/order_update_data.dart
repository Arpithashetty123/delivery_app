
import 'package:delivery/core/enums/delivery_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_update_data.freezed.dart';
part 'order_update_data.g.dart';


@freezed
abstract class OrderUpdateData with _$OrderUpdateData {
  const factory OrderUpdateData({
    required String id,
    required String deliveryId,
    required DeliveryStatus status,
    String? reason,
    
  }) = _OrderUpdateData;

  factory OrderUpdateData.fromJson(Map<String, dynamic> json) =>
      _$OrderUpdateDataFromJson(json);
}

enum OrderStatus { delivered, outForDelivery, cancelled, rescheduled }
