import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_order_metadata.freezed.dart';
part 'subscription_order_metadata.g.dart';

@freezed
class SubscriptionOrderMetadata with _$SubscriptionOrderMetadata {
  const factory SubscriptionOrderMetadata({
    required String id,
    String? deliveryId,
    required String status,
    required bool partialDelivery,
    num? deliveredQuantity,
    String? reason,
  }) = _SubscriptionOrderMetadata;

  factory SubscriptionOrderMetadata.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionOrderMetadataFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
