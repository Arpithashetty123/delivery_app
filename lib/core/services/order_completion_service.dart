import 'package:delivery/core/enums/delivery_type.dart';
import 'package:delivery/core/enums/payment_type.dart';
import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/complete_order_request.dart';
import 'package:delivery/core/providers/tracking_service_provider.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/orders/providers/complete_notifier_provider.dart';
import 'package:delivery/features/orders/widgets/select_payment_method_sheet.dart';
import 'package:delivery/features/orders/widgets/qa_cash_payment_sheet.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/core/providers/payment_methods_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class OrderCompletionService {
  static Future<bool> completeOrder({
    required BuildContext context,
    required WidgetRef ref,
    required OrderGroup orderGroup,
    PaymentType? paymentType,
    VoidCallback? onFailure,
  }) async {
    try {
      final labels = context.labels;
      
      // Check if cash needs to be collected
      if (orderGroup.cashToBeCollected?.crim != null) {
        // Show QA Cash Payment Sheet (it will handle API call internally)
        final selectedPayment = await showModalBottomSheet<String>(
          context: context,
          isScrollControlled: true,
          builder: (context) => QACashPaymentSheet(
            orderGroup: orderGroup,
          ),
        );

        if (selectedPayment != null) {
          // Handle the selected payment method
          print('Selected payment method: $selectedPayment');
          context.message('Order completed with $selectedPayment payment method');
          
          // The QACashPaymentSheet already handled the API call internally,
          // so we just need to handle the tracking and refresh logic here
          await _handlePostCompletionLogic(
            context: context,
            ref: ref,
            orderGroup: orderGroup,
          );
          return true;
        } else {
          // User cancelled modal sheet - just return without navigation
          return false;
        }
      }

      // Determine payment type if not provided (for non-cash scenarios)
      PaymentType? type = paymentType ?? (orderGroup.cashToBeCollected?.crim != null
          ? PaymentType.cashOnDelivery
          : null);

      // // Show payment method selection if both cash and wallet are available (legacy flow)
      // if (orderGroup.cashToBeCollected?.crim != null &&
      //     orderGroup.walletAmount?.crim != null) {
      //   final selectedType = await showModalBottomSheet<PaymentType>(
      //     context: context,
      //     builder: (context) => SelectPaymentMethodSheet(data: orderGroup),
      //   );
      //   if (selectedType is PaymentType) {
      //     type = selectedType;
      //   } else {
      //     return; // User cancelled modal sheet
      //   }
      // }

      // Show confirmation dialog
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(labels.completeOrderQ),
          content: (type == PaymentType.cashOnDelivery ||
                  type == PaymentType.walletAndCashOnDelivery)
              ? Text(labels.confirmIfYouHaveReceive(
                  "${orderGroup.cashToBeCollected}"))
              : null,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(labels.no),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(labels.yes),
            ),
          ],
        ),
      );

      if (confirmed != true) {
        return false; // User cancelled
      }

      // Complete the order
      final completeProvider = completeOrderNotifierProvider(orderGroup);
      final notifier = ref.read(completeProvider.notifier);
      final locationEnabled = ref.read(locationServicesEnabledProvider);
      final locationPermission = ref.read(locationPermissionProvider);
      final trackingNotifier = ref.read(trackingServiceProvider.notifier);

      await notifier.completeOrder(type);

      // Handle live tracking
      const isLiveTrackingEnabled = true;
      if (isLiveTrackingEnabled) {
        if (locationEnabled.asData?.value == true) {
          final currentOrder = orderGroup.orders.first;
          final isStandardOrExpress =
              currentOrder.deliveryType == DeliveryType.standard ||
              currentOrder.deliveryType == DeliveryType.express;

          final hasDeliveryAt = currentOrder.deliveryAt != null;

          if (isStandardOrExpress && hasDeliveryAt) {
            final permission = locationPermission.asData?.value;
            if (permission == LocationPermission.always ||
                permission == LocationPermission.whileInUse) {
              await trackingNotifier.completeTracking();
            } else {
              context.message(
                'Delivery tracking not enabled due to location permission being disabled.',
              );
            }
          }
        } else {
          context.message(
            'Delivery tracking not enabled because location services are turned off.',
          );
        }
      }

      // Refresh providers
      ref.refresh(
        getProductProvider(
          scheduleId: ref.read(selectedScheduleIdProvider) ?? "",
          date: DateTime.now(),
        ),
      );

      context.message('Order completed successfully!');
      context.go('/');
      return true;
    } catch (e) {
      context.message('Failed to complete order: ${e.toString()}');
      onFailure?.call();
      return false;
    }
  }

  static Future<void> completeOrderWithNewApi({
    required BuildContext context,
    required WidgetRef ref,
    required String orderId,
    required String storeId,
    required String partnerId,
    required String deliveryId,
    required String customerId,
    required String paymentType,
    VoidCallback? onFailure,
  }) async {
    try {
      final orderRepo = ref.read(orderRepositoryProvider);
      
      final request = CompleteOrderRequest(
        orderId: orderId,
        storeId: storeId,
        partnerId: partnerId,
        deliveryId: deliveryId,
        customerId: customerId,
        paymentType: paymentType,
      );

      final response = await orderRepo.completeOrder(body: request);
      
      if (response.status) {
        context.message(response.message);
        context.go('/');
      } else {
        context.message('Failed to complete order: ${response.message}');
        onFailure?.call();
      }
    } catch (e) {
      context.message('Failed to complete order: ${e.toString()}');
      onFailure?.call();
    }
  }

  static Future<void> _handlePostCompletionLogic({
    required BuildContext context,
    required WidgetRef ref,
    required OrderGroup orderGroup,
  }) async {
    try {
      final currentOrder = orderGroup.orders.first;
      
      // Handle live tracking after successful completion
      const isLiveTrackingEnabled = true;
      if (isLiveTrackingEnabled) {
        final locationEnabled = ref.read(locationServicesEnabledProvider);
        final locationPermission = ref.read(locationPermissionProvider);
        final trackingNotifier = ref.read(trackingServiceProvider.notifier);
        
        if (locationEnabled.asData?.value == true) {
          final isStandardOrExpress =
              currentOrder.deliveryType == DeliveryType.standard ||
              currentOrder.deliveryType == DeliveryType.express;

          final hasDeliveryAt = currentOrder.deliveryAt != null;

          if (isStandardOrExpress && hasDeliveryAt) {
            final permission = locationPermission.asData?.value;
            if (permission == LocationPermission.always ||
                permission == LocationPermission.whileInUse) {
              await trackingNotifier.completeTracking();
            } else {
              context.message(
                'Delivery tracking not enabled due to location permission being disabled.',
              );
            }
          }
        } else {
          context.message(
            'Delivery tracking not enabled because location services are turned off.',
          );
        }
      }

      // Refresh providers
      ref.refresh(
        getProductProvider(
          scheduleId: ref.read(selectedScheduleIdProvider) ?? "",
          date: DateTime.now(),
        ),
      );

      context.go('/');
    } catch (e) {
      context.message('Failed to handle post-completion logic: ${e.toString()}');
    }
  }
}
