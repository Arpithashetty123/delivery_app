import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_delivery_route.freezed.dart';
part 'subscription_delivery_route.g.dart';

@freezed
class SubscriptionDeliveryRoute with _$SubscriptionDeliveryRoute {
  const factory SubscriptionDeliveryRoute({
    @JsonKey(name: '_id') required String id,
    required String storeId,
    required String name,
    required String pickupPoint,
    required bool deliveryPartnerAssigned,
    DateTime? deletedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SubscriptionDeliveryRoute;

  factory SubscriptionDeliveryRoute.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDeliveryRouteFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
