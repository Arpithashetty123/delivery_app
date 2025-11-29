import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_wallet_data.freezed.dart';
part 'subscription_wallet_data.g.dart';

@freezed
class SubscriptionWalletData with _$SubscriptionWalletData {
  const factory SubscriptionWalletData({
    required num amount,
    required String type,
    required bool isCreditWallet,
    required num creditLimit,
  }) = _SubscriptionWalletData;

  factory SubscriptionWalletData.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionWalletDataFromJson(json);
}


