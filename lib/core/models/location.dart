// This file is "location.dart"
import 'package:freezed_annotation/freezed_annotation.dart';

part 'location.freezed.dart';
part 'location.g.dart';

// Model for nested location objects (startLocation and currentLocation)
@freezed
class Location with _$Location {
  const factory Location({
    required double latitude,
    required double longitude,
  }) = _Location;

  factory Location.fromJson(Map<String, Object?> json) =>
      _$LocationFromJson(json);
}

// Model for the top-level order location data
@freezed
class OrderLocation with _$OrderLocation {
  const factory OrderLocation({
    required String storeId,
    required String userId,
    List<String>? orderIds,
    Location? startLocation,
    Location? currentLocation,
    Location? endLocation,
    double? speed,
    @JsonKey(name: 'bearing') double? heading,
    @JsonKey(name: 'timestamp') double? timestamp,
    String? cancelledMessage,
  }) = _OrderLocation;

  factory OrderLocation.fromJson(Map<String, Object?> json) =>
      _$OrderLocationFromJson(json);
}

@freezed
class VerifyDeliveryOtp with _$VerifyDeliveryOtp {
  const factory VerifyDeliveryOtp({
    required String identity,
    required String countryCode,
    required String otp,
  }) = _VerifyDeliveryOtp;

  factory VerifyDeliveryOtp.fromJson(Map<String, Object?> json) =>
      _$VerifyDeliveryOtpFromJson(json);
}
