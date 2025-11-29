import 'dart:async';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:delivery/core/providers/tracking_service_provider.dart';
import 'package:delivery/features/dashboard/providers/live_order_inital_provider.dart';
import 'package:delivery/core/repositories/order_repository.dart';

class BackgroundTrackingManager extends StateNotifier<bool> {
  BackgroundTrackingManager() : super(false);
  
  Timer? _updateTimer;
  final Duration _updateInterval = const Duration(seconds: 30); // Update every minute

  /// Start background tracking updates
  void startBackgroundUpdates(TrackingServiceNotifier trackingNotifier, OrderRepository orderRepo) {
    if (state) return; // Already running
    
    state = true;
    
    // Initial update
    _updateLiveOrderIds(trackingNotifier, orderRepo);
    
    // Set up periodic updates
    _updateTimer = Timer.periodic(_updateInterval, (_) {
      _updateLiveOrderIds(trackingNotifier, orderRepo);
    });
  }

  /// Stop background tracking updates
  void stopBackgroundUpdates() {
    _updateTimer?.cancel();
    _updateTimer = null;
    state = false;
  }

  /// Update live order IDs from server
  Future<void> _updateLiveOrderIds(TrackingServiceNotifier trackingNotifier, OrderRepository orderRepo) async {
    try {
      // Get current live orders from server
      final liveOrderData = await orderRepo.initialTracking();
      
      print("[BackgroundTracking] Received live order data: ${liveOrderData.data.orderIds}");
      
      if (liveOrderData.data.orderIds.isNotEmpty) {
        // Update the tracking service with new live order IDs
        trackingNotifier.updateLiveOrderIds(liveOrderData.data.orderIds);
        print("[BackgroundTracking] Updated live order IDs: ${liveOrderData.data.orderIds}");
      } else {
        // Don't automatically stop tracking if no live orders - let the user complete/cancel manually
        print("[BackgroundTracking] No live orders found, but keeping tracking active for manual completion");
        // Only stop if we were tracking before and now there are no orders
        if (trackingNotifier.isTracking) {
          print("[BackgroundTracking] Keeping tracking active - user should complete/cancel manually");
        }
      }
    } catch (e) {
      print("[BackgroundTracking] Error updating live order IDs: $e");
      // Don't stop tracking on error - just log and continue
    }
  }

  @override
  void dispose() {
    stopBackgroundUpdates();
    super.dispose();
  }
}

final backgroundTrackingManagerProvider = StateNotifierProvider<BackgroundTrackingManager, bool>(
  (ref) => BackgroundTrackingManager(),
);

/// Provider to manage background tracking lifecycle
final backgroundTrackingLifecycleProvider = Provider<BackgroundTrackingManager>((ref) {
  final manager = ref.watch(backgroundTrackingManagerProvider.notifier);
  final orderRepo = ref.read(orderRepositoryProvider);
  
  // Start background updates when tracking service is active
  ref.listen(trackingServiceProvider, (previous, next) {
    if (next != null && !manager.state) {
      // Tracking started, start background updates
      manager.startBackgroundUpdates(ref.read(trackingServiceProvider.notifier), orderRepo);
    } else if (next == null && manager.state) {
      // Tracking stopped, stop background updates
      manager.stopBackgroundUpdates();
    }
  });
  
  return manager;
}); 