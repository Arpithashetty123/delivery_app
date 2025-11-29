import 'package:freezed_annotation/freezed_annotation.dart';

import 'subscription_coordinates.dart';

part 'subscription_pickup_point.freezed.dart';
part 'subscription_pickup_point.g.dart';

@freezed
class SubscriptionPickupPoint with _$SubscriptionPickupPoint {
  const factory SubscriptionPickupPoint({
    @JsonKey(name: '_id') required String id,
    required String storeId,
    required String name,
    required String address,
    required SubscriptionCoordinates coordinates,
    DateTime? deletedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: '__v') 
    int? v,
  }) = _SubscriptionPickupPoint;

  factory SubscriptionPickupPoint.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPickupPointFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
