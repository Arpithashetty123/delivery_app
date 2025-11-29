# Continuous Location Tracking Implementation

## Overview

This implementation provides continuous location tracking that persists across navigation and automatically manages tracking based on live orders from the server.

## Key Features

### 1. Global Tracking Service
- **Location**: `lib/core/providers/tracking_service_provider.dart`
- **Purpose**: Manages location tracking at the app level, persisting across navigation
- **Key Methods**:
  - `startTracking()`: Start tracking for a specific order
  - `stopTracking()`: Stop current tracking
  - `completeTracking()`: Complete tracking for current order
  - `cancelTracking()`: Cancel tracking with reason
  - `updateLiveOrderIds()`: Update the list of orders being tracked

### 2. Background Tracking Manager
- **Location**: `lib/core/providers/background_tracking_manager.dart`
- **Purpose**: Continuously monitors live orders and updates tracking service
- **Features**:
  - Updates live order IDs every minute
  - Automatically stops tracking when no live orders exist
  - Handles server communication errors gracefully

### 3. Enhanced Location Service
- **Location**: `lib/location.service.dart`
- **Improvements**:
  - Only sends updates when there are live orders to track
  - Graceful error handling to prevent tracking interruption
  - Dynamic order ID updates

### 4. UI Integration
- **Tracking Status Indicator**: `lib/features/components/tracking_status_indicator.dart`
- **Dashboard Integration**: Shows tracking status in top-right corner
- **Order Page Updates**: Uses global tracking service instead of local tracking

## How It Works

### 1. Starting Tracking
When a user accepts an order:
1. Check if live tracking is enabled
2. Verify location services and permissions
3. Get current position
4. Initiate tracking on server
5. Start global tracking service
6. Background manager begins monitoring live orders

### 2. Continuous Tracking
- Location updates are sent every 15 minutes or when distance threshold is met
- Background manager checks for live orders every minute
- If no live orders exist, tracking automatically stops
- If new orders are assigned, tracking continues with updated order IDs

### 3. Stopping Tracking
Tracking stops when:
- Order is completed
- Order is cancelled/reported as issue
- No live orders exist on server
- User manually stops tracking

## Usage

### Starting Tracking
```dart
final trackingNotifier = ref.read(trackingServiceProvider.notifier);
await trackingNotifier.startTracking(
  orderId: currentOrder.id,
  orderRepo: orderRepo,
  userId: session?.user.id ?? '',
  storeId: ref.read(selectedProvider)!.storeId,
  liveOrderIds: ref.read(liveOrderIdsProvider),
  cancelMessage: "Order cancelled by delivery partner",
);
```

### Completing Tracking
```dart
await trackingNotifier.completeTracking();
```

### Cancelling Tracking
```dart
await trackingNotifier.cancelTracking("Order cancelled due to issue");
```

### Checking Tracking Status
```dart
final isTracking = ref.watch(trackingServiceProvider) != null;
```

## Error Handling

### Network Errors
- Tracking continues even if server communication fails
- Background manager retries failed requests
- Errors are logged but don't stop tracking

### Location Permission Issues
- App requests location permissions on startup
- Shows appropriate messages when permissions are denied
- Gracefully handles location service being disabled

### Background Updates
- Background manager handles server communication
- Updates order IDs automatically
- Stops tracking when no orders are available

## Testing

### Manual Testing
1. Accept an order with live tracking enabled
2. Navigate away from order page
3. Verify tracking continues (check logs)
4. Complete or cancel order
5. Verify tracking stops

### Automated Testing
- Test location permission flows
- Test network error scenarios
- Test background order ID updates
- Test tracking persistence across navigation

## Configuration

### Update Intervals
- Location updates: 15 minutes or distance threshold
- Background order checks: 1 minute
- Location service checks: 8 seconds

### Distance Threshold
- Default: 10 meters
- Configurable in LocationTrackingService

## Logging

The implementation includes comprehensive logging:
- `[LocationTracking]`: Location service logs
- `[BackgroundTracking]`: Background manager logs
- `[STREAM]`: Raw position updates

## Dependencies

- `geolocator`: Location services
- `hooks_riverpod`: State management
- `permission_handler`: Permission handling

## Future Enhancements

1. **Battery Optimization**: Implement battery-efficient location updates
2. **Offline Support**: Cache location updates when offline
3. **Geofencing**: Add geofence-based tracking
4. **Analytics**: Track delivery performance metrics
5. **Real-time Updates**: WebSocket integration for real-time order updates 