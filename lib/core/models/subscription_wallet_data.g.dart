// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_wallet_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionWalletDataImpl _$$SubscriptionWalletDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionWalletDataImpl(
      amount: json['amount'] as num,
      type: json['type'] as String,
      isCreditWallet: json['isCreditWallet'] as bool,
      creditLimit: json['creditLimit'] as num,
    );

Map<String, dynamic> _$$SubscriptionWalletDataImplToJson(
        _$SubscriptionWalletDataImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'type': instance.type,
      'isCreditWallet': instance.isCreditWallet,
      'creditLimit': instance.creditLimit,
    };
