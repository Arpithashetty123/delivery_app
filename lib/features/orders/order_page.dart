// ignore_for_file: use_build_context_synchronously
import 'dart:async';

import 'package:delivery/core/api_config.dart';
import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/core/enums/delivery_type.dart';
import 'package:delivery/core/enums/payment_type.dart';
import 'package:delivery/core/models/address.dart';
import 'package:delivery/core/models/location.dart';
import 'package:delivery/core/models/order_group_params.dart';
import 'package:delivery/core/models/otp_response.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/core/services/order_completion_service.dart';
import 'package:delivery/features/auth/customer_verify.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/auth/providers/settings_provider.dart';
import 'package:delivery/features/components/bottom_button_wrapper.dart';
import 'package:delivery/features/components/loading_layer.dart';
import 'package:delivery/features/components/outlined_card.dart';
import 'package:delivery/features/components/svg_icon.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/widgets/instants_view.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/orders/providers/complete_notifier_provider.dart';
import 'package:delivery/features/orders/providers/order_group_provider.dart';
import 'package:delivery/features/orders/widgets/items_view.dart';
import 'package:delivery/features/orders/widgets/order_status_label.dart';
import 'package:delivery/features/orders/widgets/report_issue_sheet.dart';
import 'package:delivery/features/orders/widgets/reschedule_sheet.dart';
import 'package:delivery/features/orders/widgets/select_payment_method_sheet.dart';
import 'package:delivery/features/orders/widgets/qa_cash_payment_sheet.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/location.service.dart';
import 'package:delivery/core/providers/tracking_service_provider.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher_string.dart';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Assuming Riverpod for state management

class OrderPage extends ConsumerStatefulWidget {
  const OrderPage({super.key, required this.params});

  final OrderGroupParams params;

  @override
  ConsumerState<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends ConsumerState<OrderPage> {
  String _cancelMesg = '';
  Timer? _locationCheckTimer; // Add timer variable

  @override
  void initState() {
    super.initState();
    // Set up periodic check every 8 seconds
    _locationCheckTimer = Timer.periodic(const Duration(seconds: 8), (timer) {
      // This will be handled by the provider now
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = orderGroupProvider(widget.params);
    final orderAsync = ref.watch(provider);
    final labels = context.labels;
    final orderRepo = ref.read(orderRepositoryProvider);
    final session = ref.read(sessionProvider);
    final addonSettingsAsync = ref.watch(addonSettingsProvider);

    // Global tracking service providers
    final trackingNotifier = ref.read(trackingServiceProvider.notifier);
    final locationEnabled = ref.watch(locationServicesEnabledProvider);
    final locationPermission = ref.watch(locationPermissionProvider);
    return addonSettingsAsync.when(
      data: (data) {
        return orderAsync.when(
          data: (order) {
            final completeProvider = completeOrderNotifierProvider(order);
            final state = ref.watch(completeProvider);
            final notifier = ref.read(completeProvider.notifier);

            final addonsettings = ref.read(addonSettingsProvider).asData?.value;
            final isLiveTrackingEnabled =
                addonsettings?.isLiveTrackingEnabled ?? false;
            final otpOnDelivery = addonsettings?.otpOnDelivery ?? false;

            final isOutForDeliveryExists = order.orders
                .any((e) => e.status == DeliveryStatus.outForDelivery);
            final isAcceptNeeded = order.orders
                .any((v) => v.status == DeliveryStatus.assignedForDelivery);
            final address = order.orders.first.address;

            final notes = order.orders.where((e) {
              final note = e.notes?.customerNote?.crim;
              return note != null && note.trim().isNotEmpty;
            }).toList();

            return LoadingLayer(
              loading: state.loading,
              child: Scaffold(
                bottomNavigationBar: BottomButtonWrapper(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (isOutForDeliveryExists) ...[
                        FilledButton(
                          onPressed: () async {
                            // Show payment method selection bottom sheet
                            // final selectedPayment = await showModalBottomSheet<String>(
                            //   context: context,
                            //   isScrollControlled: true,
                            //   builder: (context) => const QACashPaymentSheet(),
                            // );

                            // if (selectedPayment != null) {
                            //   // Handle the selected payment method
                            //   print('Selected payment method: $selectedPayment');
                            //   // You can add your completion logic here
                            //   context.message('Order completed with $selectedPayment payment method');
                            // }

                            final customerId = order.customer.id;

                            if (otpOnDelivery) {
                              try {
                                final otpResponse = await orderRepo
                                    .sendDeliveryOtp(customerId: customerId);

                                if (otpResponse != null) {
                                  final otpSentAt = DateTime.now();

                                  context.go(
                                    '/CustomerVerify',
                                    extra: {
                                      'otpResponse': otpResponse,
                                      'otpSentAt': otpSentAt,
                                      'orderGroup': order,
                                    },
                                  );
                                } else {
                                  context.message(
                                      'Failed to send OTP. Please try again.');
                                }
                              } catch (e) {
                                context.message('Error sending OTP: $e');
                              }
                              return;
                            }

                            // Proceed with the rest of the flow if otpOnDelivery is false
                            try {
                              final orderCompleted = await OrderCompletionService.completeOrder(
                                context: context,
                                ref: ref,
                                orderGroup: order,
                              );
                              // Only navigate back if order was actually completed
                              if (orderCompleted) {
                                context.pop();
                              }
                            } catch (e) {
                              context.message(e.toString());
                            }
                          },
                          child: const Text('Complete Order'),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () async {
                                final bool? value = await showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (context) => RescheduleSheet(
                                    provider: completeProvider,
                                    order: order.orders.first,
                                  ),
                                );
                                if (value == true) {
                                  try {
                                    await notifier.reschedule();
                                    context.pop();
                                  } catch (e) {
                                    context.error(e);
                                  }
                                }
                              },
                              child: const Text("Reschedule"),
                            ),
                            TextButton(
                              onPressed: () async {
                                final value = await showModalBottomSheet<bool>(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (context) => ReportIssueSheet(
                                    provider: completeProvider,
                                    order: order.orders.first,
                                  ),
                                );

                                if (value == true) {
                                  try {
                                    final currentOrder = order.orders.first;

                                    final updatedState =
                                        ref.read(completeProvider);
                                    final update =
                                        updatedState.data.orders.firstWhere(
                                      (element) =>
                                          element.id == currentOrder.id,
                                    );
                                    final reason = update.reason ??
                                        "Order cancelled by delivery partner";

                                    setState(() {
                                      _cancelMesg = reason;
                                    });

                                    await notifier.reportAnIssue();

                                    if (isLiveTrackingEnabled == true) {
                                      if (locationEnabled.asData?.value ==
                                          true) {
                                        final isStandardOrExpress =
                                            currentOrder.deliveryType ==
                                                    DeliveryType.standard ||
                                                currentOrder.deliveryType ==
                                                    DeliveryType.express;

                                        final hasDeliveryAt =
                                            currentOrder.deliveryAt != null;

                                        if (isStandardOrExpress &&
                                            hasDeliveryAt) {
                                          await trackingNotifier
                                              .cancelTracking(_cancelMesg);
                                        }
                                      } else {
                                        context.message(
                                          'Delivery tracking cancel skipped because location services are turned off.',
                                        );
                                      }
                                    }

                                    context.pop();
                                  } catch (e) {
                                    context.error(e.toString());
                                  }
                                }
                              },
                              child: const Text("Report Issue"),
                            ),
                          ],
                        ),
                      ],
                      if (isAcceptNeeded)
                        FilledButton(
                          onPressed: () async {
                            try {
                              // Always accept the order first
                              await notifier.acceptOrder();

                              final currentOrder = order.orders.first;

                              // Only attempt tracking if live tracking is enabled
                              if (isLiveTrackingEnabled == true) {
                                // Check if location services are enabled
                                if (locationEnabled.asData?.value == true) {
                                  final isStandardOrExpress =
                                      currentOrder.deliveryType ==
                                              DeliveryType.standard ||
                                          currentOrder.deliveryType ==
                                              DeliveryType.express;

                                  final hasDeliveryAt =
                                      currentOrder.deliveryAt != null;

                                  if (isStandardOrExpress && hasDeliveryAt) {
                                    final permission =
                                        locationPermission.asData?.value;
                                    if (permission ==
                                            LocationPermission.always ||
                                        permission ==
                                            LocationPermission.whileInUse) {
                                      // Get current position
                                      final position = await ref
                                          .read(currentPositionProvider.future);
                                      if (position != null) {
                                        final orderLocation = OrderLocation(
                                          storeId: ref
                                              .read(selectedProvider)!
                                              .storeId,
                                          userId: session?.user.id ?? '',
                                          orderIds: [currentOrder.id],
                                          startLocation: Location(
                                            latitude: position.latitude,
                                            longitude: position.longitude,
                                          ),
                                          currentLocation: Location(
                                            latitude: position.latitude,
                                            longitude: position.longitude,
                                          ),
                                          speed: position.speed,
                                          heading: position.heading,
                                          timestamp: position
                                              .timestamp.millisecondsSinceEpoch
                                              .toDouble(),
                                        );

                                        await orderRepo
                                            .initiateTracking(orderLocation);

                                        // Start global tracking service
                                        await trackingNotifier.startTracking(
                                          orderId: currentOrder.id,
                                          orderRepo: orderRepo,
                                          userId: session?.user.id ?? '',
                                          storeId: ref
                                              .read(selectedProvider)!
                                              .storeId,
                                          liveOrderIds:
                                              ref.read(liveOrderIdsProvider),
                                          cancelMessage: _cancelMesg.isNotEmpty
                                              ? _cancelMesg
                                              : "Order cancelled by delivery partner",
                                        );
                                      }
                                    } else {
                                      context.message(
                                        'Delivery tracking not enabled due to location permission being disabled.',
                                      );
                                    }
                                  } else {
                                    context.message(
                                      'Delivery tracking skipped due to unsupported delivery type or missing delivery time.',
                                    );
                                  }
                                } else {
                                  context.message(
                                    'Delivery tracking not enabled because location services are turned off.',
                                  );
                                }
                              }

                              // Refresh order state regardless
                              ref.refresh(provider);
                            } catch (e) {
                              context.error(e);
                            }
                          },
                          child: Text(labels.acceptOrder),
                        ),
                    ],
                  ),
                ),
                appBar: AppBar(
                  title: Text(labels.orderDetails),
                ),
                body: ListView(
                  children: [
                    if (locationEnabled.asData?.value == false &&
                        isLiveTrackingEnabled == true)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: OutlinedCard(
                          outlineColor:
                              context.scheme.outlineVariant.withOpacity(0.5),
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              'Location services are off. Please enable them to track the delivery order.',
                              style: context.style.bodyMedium?.copyWith(
                                color: context.scheme.error,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: OutlinedCard(
                        outlineColor:
                            context.scheme.outlineVariant.withOpacity(0.5),
                        margin: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    address.receiverName?.crim ??
                                        order.customer.name ??
                                        '',
                                    style: context.style.titleSmall,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    address.formated,
                                    style: context.style.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              height: 0,
                              color: context.scheme.outlineVariant
                                  .withOpacity(0.5),
                            ),
                            Row(
                              children: [
                                if (order.orders.firstOrNull?.address.lat !=
                                        null &&
                                    order.orders.firstOrNull?.address.lng !=
                                        null) ...[
                                  Expanded(
                                    child: TextButton.icon(
                                      icon: SvgIcon(
                                        IconAssets.locationPin,
                                        color: context.scheme.secondary,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        context.launchMapRoute(
                                          order.orders.first.address.lat,
                                          order.orders.first.address.lng,
                                        );
                                      },
                                      label: Text(
                                        labels.showDirection,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 1,
                                    height: 32,
                                    color: context.scheme.outlineVariant
                                        .withOpacity(0.5),
                                  ),
                                ],
                                Expanded(
                                  child: TextButton.icon(
                                    icon: SvgIcon(
                                      IconAssets.callRing,
                                      color: context.scheme.secondary,
                                      size: 20,
                                    ),
                                    onPressed: () async {
                                      final phoneNumber = order
                                              .orders
                                              .firstOrNull
                                              ?.address
                                              .receiverMobileNumber
                                              ?.crim ??
                                          order.orders.firstOrNull?.address
                                              .mobile.crim ??
                                          order.customer.phone ??
                                          '';
                                      print('tel:$phoneNumber');
                                      final value = await launchUrlString(
                                          'tel:$phoneNumber');
                                      debugPrint("$value");
                                    },
                                    label: Text(
                                      labels.contactCustomer,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (notes.isNotEmpty) ...[
                      Divider(
                        thickness: 8,
                        color: context.scheme.outlineVariant.withOpacity(0.25),
                      ),
                      ...notes.map(
                        (e) {
                          final note = e.notes!.customerNote!.crim;

                          return Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: OutlinedCard(
                                outlineColor: context.scheme.outlineVariant
                                    .withOpacity(0.5),
                                margin: EdgeInsets.zero,
                                child: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "Customer Notes",
                                              style: context.style.titleMedium,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Divider(height: 32),
                                      Text(
                                        note ?? '',
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            context.style.bodyMedium?.copyWith(
                                          color: context.scheme.outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ));
                        },
                      ),
                    ],
                    Divider(
                      thickness: 8,
                      color: context.scheme.outlineVariant.withOpacity(0.25),
                    ),
                    ...order.orders.map(
                      (e) {
                        final delivery = state.data.orders
                            .firstWhere((element) => element.id == e.id);
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("${labels.orderId}: ${e.number}"),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.paymentType.capLabel),
                                      OrderStatusLabel(status: e.status),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  ItemsView(
                                    e: e,
                                    provider: completeProvider,
                                  ),
                                  if (e.status != DeliveryStatus.cancelled)
                                    Divider(
                                      thickness: 8,
                                      color: context.scheme.outlineVariant
                                          .withOpacity(0.25),
                                    ),
                                  if (e.status == DeliveryStatus.cancelled) ...[
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: OutlinedCard(
                                        backgroundColor: context.scheme.surface,
                                        child: Padding(
                                          padding: const EdgeInsets.all(12.0),
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                WidgetSpan(
                                                  child: SvgPicture.asset(
                                                    IconAssets.closeButton,
                                                    height: 14,
                                                    width: 14,
                                                  ),
                                                ),
                                                const WidgetSpan(
                                                  child: SizedBox(width: 5),
                                                ),
                                                TextSpan(
                                                    text: "Reason for Cancel :",
                                                    style: context
                                                        .style.bodyMedium),
                                                const WidgetSpan(
                                                  child: SizedBox(width: 5),
                                                ),
                                                TextSpan(
                                                  text: delivery.reason ?? '',
                                                  style:
                                                      context.style.labelLarge,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.all(16.0).copyWith(top: 0),
                      child: Column(
                        children: [
                          if (order.cashToBeCollected?.crim != null) ...[
                            Material(
                              borderRadius: BorderRadius.circular(8),
                              color: context.scheme.secondaryContainer
                                  .withOpacity(0.75),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Row(
                                  children: [
                                    const SvgIcon(
                                      IconAssets.money,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(labels.cashToBeCollected),
                                    ),
                                    Text(
                                      order.cashToBeCollected!.asRupee(ref),
                                      style: context.style.titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          if (order.cashCollected?.crim != null) ...[
                            Material(
                              borderRadius: BorderRadius.circular(8),
                              color: context.scheme.secondaryContainer
                                  .withOpacity(0.75),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Row(
                                  children: [
                                    const SvgIcon(
                                      IconAssets.money,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text("Cash collected"),
                                    ),
                                    Text(
                                      order.cashCollected!.asRupee(ref),
                                      style: context.style.titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          if (order.walletDebited?.crim != null) ...[
                            Material(
                              borderRadius: BorderRadius.circular(8),
                              color: context.scheme.secondaryContainer
                                  .withOpacity(0.75),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Row(
                                  children: [
                                    const Icon(
                                        Icons.account_balance_wallet_outlined),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text("Wallet debited"),
                                    ),
                                    Text(
                                      order.walletDebited!.asRupee(ref),
                                      style: context.style.titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          error: (error, stackTrace) {
            return Text("Error");
          },
          loading: () => Scaffold(
            appBar: AppBar(title: Text('')),
            body: Center(child: CircularProgressIndicator()),
          ),
        );
      },
      error: (e, s) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("$e"),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  ref.refresh(provider);
                },
                child: const Text('Refresh'),
              ),
            ],
          ),
        ),
      ),
      loading: () => Scaffold(
        appBar: AppBar(title: Text('')),
        body: Center(child: CircularProgressIndicator()),
      ),
    );
  }

  @override
  void dispose() {
    _locationCheckTimer?.cancel(); // Cancel the timer
    super.dispose();
  }
}
