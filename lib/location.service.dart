import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:delivery/core/models/location.dart';
import 'package:delivery/core/repositories/order_repository.dart';

class LocationTrackingService {
  StreamSubscription<Position>? _positionSubscription;
  Timer? _periodicTimer;
  Position? _initialPosition;
  Position? _lastSentPosition;
  DateTime? _lastSentTime;

  final String endpoint;
  final Duration updateInterval;
  final double distanceThreshold;
  final String userId;
  final String storeId;
  final List<String> orderIds;
  final OrderRepository orderRepo;
  final List<String> liveOrderIds;

  final String? cancelMesg;

  /// Update the list of live order IDs
  void updateLiveOrderIds(List<String> newLiveOrderIds) {
    liveOrderIds.clear();
    liveOrderIds.addAll(newLiveOrderIds);
    print("[LocationTracking] Updated live order IDs: $liveOrderIds");
  }

  LocationTrackingService({
    required this.storeId,
    required this.endpoint,
    required this.userId,
    required this.orderIds,
    required this.orderRepo,
    required this.liveOrderIds,
    this.updateInterval = const Duration(seconds: 30),
    this.distanceThreshold = 10, // meters
    this.cancelMesg = "Order cancelled by delivery partner",
  });

  /// Start tracking if permissions are granted
  Future<void> startTracking() async {
    final hasPermission = await _ensurePermissions();
    if (!hasPermission) return;

    try {
      // Capture initial position but don't send it
      _initialPosition = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );
      print("[LocationTracking] Initial position: $_initialPosition");
    } catch (e) {
      print("[LocationTracking] Failed to get initial position: $e");
      return;
    }

    // Start periodic timer for guaranteed 30-second updates
    _startPeriodicTimer();

    // Start location stream for movement-based updates
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: distanceThreshold.toInt(),
      ),
    ).listen((position) {
      print('[STREAM] Raw position update: $position');
      // Use unawaited since we don't want to block the stream
      _handleNewPosition(position).catchError((error) {
        print('[STREAM] Error handling position update: $error');
      });
    });
  }

  /// Start periodic timer for guaranteed updates every 30 seconds
  void _startPeriodicTimer() {
    print("[LocationTracking] Starting periodic timer...");
    _periodicTimer?.cancel();
    _periodicTimer = Timer.periodic(updateInterval, (_) async {
      print("[LocationTracking] Periodic timer triggered at ${DateTime.now()}");
      try {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.bestForNavigation,
          ),
        );
        print("[LocationTracking] Got position from periodic timer: $position");
        await _handleNewPosition(position);
      } catch (e) {
        print("[LocationTracking] Error getting position in periodic timer: $e");
      }
    });
    print("[LocationTracking] Started periodic timer with ${updateInterval.inSeconds}s interval at ${DateTime.now()}");
  }

  /// Stop tracking
  void stopTracking() {
    _positionSubscription?.cancel();
    _positionSubscription = null;
    _periodicTimer?.cancel();
    _periodicTimer = null;
    _initialPosition = null;
    print("[LocationTracking] Tracking stopped");
  }

  /// Permission helper
  Future<bool> _ensurePermissions() async {
    LocationPermission permission = await Geolocator.checkPermission();
    print('[DEBUG] Current permission: $permission');

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      print('[DEBUG] Requested permission: $permission');
      
      // If still denied after request, return false
      if (permission == LocationPermission.denied) {
        print('[DEBUG] Permission denied by user');
        return false;
      }
    }
    
    // Handle deniedForever case
    if (permission == LocationPermission.deniedForever) {
      print('[DEBUG] Permission permanently denied. User needs to enable in settings.');
      return false;
    }
    
    print('[DEBUG] Final permission: $permission');

    final isServiceEnabled = await Geolocator.isLocationServiceEnabled();
    print('[DEBUG] Location service enabled: $isServiceEnabled');
    
    if (!isServiceEnabled) {
      print('[DEBUG] Location services are disabled. Please enable in device settings.');
      return false;
    }

    return permission == LocationPermission.always ||
           permission == LocationPermission.whileInUse;
  }

  Future<void> _handleNewPosition(Position position) async {
    print(
        "[LocationTracking] New position: $position, accuracy: ${position.accuracy} meters");

    // Log distance from initial position (optional debug info)
    final double distanceFromInitial = _initialPosition == null
        ? 0.0
        : Geolocator.distanceBetween(
            _initialPosition!.latitude,
            _initialPosition!.longitude,
            position.latitude,
            position.longitude,
          );
    print(
        "[LocationTracking] Distance from initial: $distanceFromInitial meters");

    // Check if we have any orders to track
    print("[LocationTracking] Current live order IDs: $liveOrderIds");
    print("[LocationTracking] Current order IDs: $orderIds");
    
    // Only send updates if we have orders to track
    final ordersToTrack = liveOrderIds.isNotEmpty ? liveOrderIds : orderIds;
    
    if (ordersToTrack.isNotEmpty) {
      print("[LocationTracking] Sending update to server with orders: $ordersToTrack");
      await _sendToServer(position, ordersToTrack);
    } else {
      print("[LocationTracking] No orders to track, skipping server update");
    }

    _lastSentTime = DateTime.now();
    _lastSentPosition = position;

    print(
        "[LocationTracking] Update sent at $_lastSentTime with position $_lastSentPosition");
  }

  /// Send update-tracking data to backend
  Future<void> _sendToServer(Position position, [List<String>? orderIdsToUse]) async {
    try {
      final orderLocation = OrderLocation(
        storeId: storeId,
        userId: userId,
        orderIds: orderIdsToUse ?? liveOrderIds,
        currentLocation: Location(
          latitude: position.latitude,
          longitude: position.longitude,
        ),
        speed: position.speed,
        heading: position.heading,
        timestamp: position.timestamp.millisecondsSinceEpoch.toDouble(),
      );

      print("[LocationTracking] Sending to server: ${orderLocation.toJson()}");
      await orderRepo.updateTracking(orderLocation);
      print("[LocationTracking] Update sent successfully");
    } catch (e, stackTrace) {
      print("[LocationTracking] Error sending update: $e");
      print("[LocationTracking] Stack trace: $stackTrace");
      
      // Don't throw the error, just log it to prevent tracking from stopping
      // The background manager will handle retrying and updating order IDs
    }
  }

  /// Complete tracking
  Future<void> completeTracking() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );

      final orderLocation = OrderLocation(
        storeId: storeId,
        userId: userId,
        orderIds: orderIds,
        endLocation: Location(
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      );

      await orderRepo.completeTracking(orderLocation);
      print("[LocationTracking] Sent complete: ${orderLocation.toJson()}");
      stopTracking();
    } catch (e) {
      print("[LocationTracking] Error sending complete: $e");
    }
  }

  /// Cancel tracking
  Future<void> cancelTracking(String reason) async {
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );

      final orderLocation = OrderLocation(
        storeId: storeId,
        userId: userId,
        orderIds: orderIds,
        endLocation: Location(
          latitude: position.latitude,
          longitude: position.longitude,
        ),
        cancelledMessage: reason.isNotEmpty
            ? reason
            : (cancelMesg ?? "Order cancelled by delivery partner"),
      );

      await orderRepo.cancelTracking(orderLocation);
      print("[LocationTracking] Sent cancel: ${orderLocation.toJson()}");
      stopTracking();
    } catch (e) {
      print("[LocationTracking] Error sending cancel: $e");
    }
  }
}
