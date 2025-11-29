import 'package:freezed_annotation/freezed_annotation.dart';

import 'subscription_order_generate_time.dart';
import 'subscription_payment_cutoff_time.dart';

part 'subscription_schedule.freezed.dart';
part 'subscription_schedule.g.dart';

@freezed
class SubscriptionSchedule with _$SubscriptionSchedule {
  const factory SubscriptionSchedule({
    @JsonKey(name: '_id') required String id,
    String? storeId,
    required String name,
    required String deliveryTime,
    required SubscriptionOrderGenerateTime orderGenerateTime,
    required SubscriptionPaymentCutOffTime paymentCutOffTime,
    bool? deliveryPartnerAssigned,
    DateTime? deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SubscriptionSchedule;

  factory SubscriptionSchedule.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionScheduleFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
