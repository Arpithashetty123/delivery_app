// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_methods_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentMethodsResponseImpl _$$PaymentMethodsResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentMethodsResponseImpl(
      status: json['status'] as bool,
      path: json['path'] as String,
      statusCode: json['statusCode'] as String,
      data: PaymentMethodsData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$PaymentMethodsResponseImplToJson(
        _$PaymentMethodsResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'path': instance.path,
      'statusCode': instance.statusCode,
      'data': instance.data,
      'message': instance.message,
    };

_$PaymentMethodsDataImpl _$$PaymentMethodsDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentMethodsDataImpl(
      onlinePayment: json['onlinePayment'] as bool?,
      onlinePaymentData: json['onlinePaymentData'] == null
          ? null
          : OnlinePaymentData.fromJson(
              json['onlinePaymentData'] as Map<String, dynamic>),
      cashOnDelivery: json['cashOnDelivery'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$PaymentMethodsDataImplToJson(
        _$PaymentMethodsDataImpl instance) =>
    <String, dynamic>{
      'onlinePayment': instance.onlinePayment,
      'onlinePaymentData': instance.onlinePaymentData,
      'cashOnDelivery': instance.cashOnDelivery,
      'message': instance.message,
    };

_$OnlinePaymentDataImpl _$$OnlinePaymentDataImplFromJson(
        Map<String, dynamic> json) =>
    _$OnlinePaymentDataImpl(
      status: json['status'] as String,
      paymentSessionId: json['paymentSessionId'] as String,
      paymentUrl: json['paymentUrl'] as String,
      paymentGatewayType: json['paymentGatewayType'] as String,
      qrCode: json['qrCode'] as String,
    );

Map<String, dynamic> _$$OnlinePaymentDataImplToJson(
        _$OnlinePaymentDataImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'paymentSessionId': instance.paymentSessionId,
      'paymentUrl': instance.paymentUrl,
      'paymentGatewayType': instance.paymentGatewayType,
      'qrCode': instance.qrCode,
    };
