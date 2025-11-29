import 'package:delivery/core/models/subscription_wallet_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_data.freezed.dart';
part 'customer_data.g.dart';

@freezed
class CustomerData with _$CustomerData {
  const factory CustomerData(
      {@JsonKey(name: '_id') required String id,
      required String name,
      required String phone,
      required List<SubscriptionWalletData> walletData}) = _CustomerData;

  factory CustomerData.fromJson(Map<String, dynamic> json) =>
      _$CustomerDataFromJson(json);
}
