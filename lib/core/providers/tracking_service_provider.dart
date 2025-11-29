import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:delivery/location.service.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/providers/live_order_inital_provider.dart';

class TrackingServiceNotifier extends StateNotifier<LocationTrackingService?> {
  TrackingServiceNotifier() : super(null);

  /// Start tracking for a specific order
  Future<void> startTracking({
    required String orderId,
    required OrderRepository orderRepo,
    required String userId,
    required String storeId,
    required List<String> liveOrderIds,
    String? cancelMessage,
  }) async {
    print("[TrackingService] Starting tracking for order: $orderId");
    print("[TrackingService] Live order IDs: $liveOrderIds");
    
    // Stop any existing tracking
    await stopTracking();

    final trackingService = LocationTrackingService(
      storeId: storeId,
      endpoint: 'tracking/update-tracking', // Will be prefixed with base URL
      userId: userId,
      orderIds: [orderId],
      orderRepo: orderRepo,
      liveOrderIds: List<String>.from(liveOrderIds), // Create a copy
      updateInterval: const Duration(seconds: 30), // Send updates every 30 seconds
      cancelMesg: cancelMessage ?? "Order cancelled by delivery partner",
    );

    await trackingService.startTracking();
    state = trackingService;
    print("[TrackingService] Tracking service started successfully");
  }

  /// Update live order IDs for current tracking
  void updateLiveOrderIds(List<String> newLiveOrderIds) {
    print("[TrackingService] Updating live order IDs: $newLiveOrderIds");
    if (state != null) {
      state!.updateLiveOrderIds(newLiveOrderIds);
      print("[TrackingService] Live order IDs updated successfully");
    } else {
      print("[TrackingService] No tracking service active, cannot update live order IDs");
    }
  }

  /// Stop current tracking
  Future<void> stopTracking() async {
    if (state != null) {
      state!.stopTracking();
      state = null;
    }
  }

  /// Complete tracking for current order
  Future<void> completeTracking() async {
    if (state != null) {
      await state!.completeTracking();
      state = null;
    }
  }

  /// Cancel tracking for current order
  Future<void> cancelTracking(String reason) async {
    if (state != null) {
      await state!.cancelTracking(reason);
      state = null;
    }
  }

  /// Check if currently tracking
  bool get isTracking => state != null;

  /// Get current tracking service
  LocationTrackingService? get currentService => state;
}

final trackingServiceProvider = StateNotifierProvider<TrackingServiceNotifier, LocationTrackingService?>(
  (ref) => TrackingServiceNotifier(),
);

/// Provider to check if location services are enabled
final locationServicesEnabledProvider = FutureProvider<bool>((ref) async {
  try {
    return await Geolocator.isLocationServiceEnabled();
  } catch (e) {
    return false;
  }
});

/// Provider to check location permissions
final locationPermissionProvider = FutureProvider<LocationPermission>((ref) async {
  return await Geolocator.checkPermission();
});

/// Provider to get current position
final currentPositionProvider = FutureProvider<Position?>((ref) async {
  try {
    final hasPermission = await Geolocator.checkPermission();
    if (hasPermission == LocationPermission.denied) {
      final newPermission = await Geolocator.requestPermission();
      if (newPermission != LocationPermission.always && 
          newPermission != LocationPermission.whileInUse) {
        return null;
      }
    }
    
    final isEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isEnabled) {
      return null;
    }
    
    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
      ),
    );
  } catch (e) {
    return null;
  }
}); 