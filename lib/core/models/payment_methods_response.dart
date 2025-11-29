import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_methods_response.freezed.dart';
part 'payment_methods_response.g.dart';

@freezed
class PaymentMethodsResponse with _$PaymentMethodsResponse {
  const factory PaymentMethodsResponse({
    required bool status,
    required String path,
    required String statusCode,
    required PaymentMethodsData data,
    required String message,
  }) = _PaymentMethodsResponse;

  factory PaymentMethodsResponse.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodsResponseFromJson(json);
}

@freezed
class PaymentMethodsData with _$PaymentMethodsData {
  const factory PaymentMethodsData({
     bool? onlinePayment,
    OnlinePaymentData? onlinePaymentData,
     bool? cashOnDelivery,
    String? message
  }) = _PaymentMethodsData;

  factory PaymentMethodsData.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodsDataFromJson(json);
}

@freezed
class OnlinePaymentData with _$OnlinePaymentData {
  const factory OnlinePaymentData({
    required String status,
    required String paymentSessionId,
    required String paymentUrl,
    required String paymentGatewayType,
        required String qrCode,

    
  }) = _OnlinePaymentData;

  factory OnlinePaymentData.fromJson(Map<String, dynamic> json) =>
      _$OnlinePaymentDataFromJson(json);
}

