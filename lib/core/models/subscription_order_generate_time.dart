import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_order_generate_time.freezed.dart';
part 'subscription_order_generate_time.g.dart';

@freezed
class SubscriptionOrderGenerateTime with _$SubscriptionOrderGenerateTime {
  const factory SubscriptionOrderGenerateTime({
    required String time,
    required String day,
  }) = _SubscriptionOrderGenerateTime;

  factory SubscriptionOrderGenerateTime.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionOrderGenerateTimeFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
