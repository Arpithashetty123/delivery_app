import 'package:delivery/core/models/subscription_order_data.dart';
import 'package:delivery/core/models/subscription_order_metadata.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'write_subscription_order_state.freezed.dart';

@freezed
class WriteSubscriptionOrderState with _$WriteSubscriptionOrderState {
  const factory WriteSubscriptionOrderState({
    required SubscriptionOrderData subscriptionOrderData,
    @Default(false) bool loading,
    @Default([]) List<SubscriptionOrderMetadata> orders,
    @Default([]) List<SubscriptionOrderMetadata> ordersTobeSend,
  }) = _WriteSubscriptionOrderState;
}
