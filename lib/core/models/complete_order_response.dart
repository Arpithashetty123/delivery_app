import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_order_response.freezed.dart';
part 'complete_order_response.g.dart';

@freezed
class CompleteOrderResponse with _$CompleteOrderResponse {
  const factory CompleteOrderResponse({
    required String code,
    required bool status,
    required String path,
    required String statusCode,
    required CompleteOrderData data,
    required String message,
  }) = _CompleteOrderResponse;

  factory CompleteOrderResponse.fromJson(Map<String, dynamic> json) =>
      _$CompleteOrderResponseFromJson(json);
}

@freezed
class CompleteOrderData with _$CompleteOrderData {
  const factory CompleteOrderData({
    required String message,
    required String status,
  }) = _CompleteOrderData;

  factory CompleteOrderData.fromJson(Map<String, dynamic> json) =>
      _$CompleteOrderDataFromJson(json);
}
