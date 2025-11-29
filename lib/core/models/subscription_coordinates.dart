import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_coordinates.freezed.dart';
part 'subscription_coordinates.g.dart';

@freezed
class SubscriptionCoordinates with _$SubscriptionCoordinates {
  const factory SubscriptionCoordinates({
    required double lat,
    required double lng,
  }) = _SubscriptionCoordinates;

  factory SubscriptionCoordinates.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCoordinatesFromJson(json);

  @override
  Map<String, dynamic> toJson() => super.toJson();
}
