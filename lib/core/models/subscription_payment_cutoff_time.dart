import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_payment_cutoff_time.freezed.dart';
part 'subscription_payment_cutoff_time.g.dart';

@freezed
class SubscriptionPaymentCutOffTime with _$SubscriptionPaymentCutOffTime {
  const factory SubscriptionPaymentCutOffTime({
    required String time,
    required String day,
  }) = _SubscriptionPaymentCutOffTime;

  factory SubscriptionPaymentCutOffTime.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPaymentCutOffTimeFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
