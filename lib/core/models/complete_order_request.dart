import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_order_request.freezed.dart';
part 'complete_order_request.g.dart';

@freezed
class CompleteOrderRequest with _$CompleteOrderRequest {
  const factory CompleteOrderRequest({
    required String orderId,
    required String storeId,
    required String partnerId,
    required String deliveryId,
    required String customerId,
    required String paymentType,
  }) = _CompleteOrderRequest;

  factory CompleteOrderRequest.fromJson(Map<String, dynamic> json) =>
      _$CompleteOrderRequestFromJson(json);
}
