import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/dashboard/providers/subscription_schedule_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/subscription/partial_delivery_screen.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/features/subscription/providers/get_subscription_customer_provider.dart';
import 'package:delivery/features/subscription/providers/write_subscription_order_provider.dart';
import 'package:delivery/features/subscription/widgets/admin_note_card.dart';
import 'package:delivery/features/subscription/widgets/cancel_order_bottum_sheet.dart';
import 'package:delivery/features/subscription/widgets/customer_info_card.dart';
import 'package:delivery/features/subscription/widgets/flexibox_product_dialogue.dart';
import 'package:delivery/features/subscription/widgets/item_list_tile.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SubscriptionOrderDetailsPage extends HookConsumerWidget {
  final SubscriptionCustomerData data;
  final String selectedScheduleId;
  final String deliveryRouteId;
  const SubscriptionOrderDetailsPage(
      {super.key,
      required this.data,
      required this.selectedScheduleId,
      required this.deliveryRouteId});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final provider = writeSubscriptionOrderProviderProvider();
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);

    print("dataaaa" + data.customerAddress.toString());

    return Scaffold(
      appBar: AppBar(
        title: Text('Order Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomerInfoCard(
              address: data.customerAddress.copyWith(
                  mobile: data.customerAddress.receiverMobileNumber?.crim ?? data.customerAddress.mobile.crim ??
                      data.customerData.phone),
            ),

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
            //   child: Row(
            //     children: [
            //       Text(
            //         'Cash on Delivery',
            //         style: context.style.titleSmall,
            //       ),
            //       const Spacer(),
            //       Icon(
            //         Icons.circle,
            //         color: customGreen,
            //         size: 14,
            //       ),
            //       SizedBox(width: 4),
            //       Text(
            //         'Express delivery',
            //         style: context.style.titleSmall,
            //       ),
            //     ],
            //   ),
            // ),
            Divider(),
            // AdminNoteCard(),
            // SizedBox(height: 4),
            // CustomerNoteCard(),
            // Divider(),
            // OrderSummaryCard(),
            // Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         children: [
            //           Text(
            //             "25 Dec, 2023 ",
            //             style: context.style.titleSmall,
            //           ),
            //         ],
            //       ),
            //       SizedBox(height: 8),
            //       Text(
            //         'Item List',
            //         style: context.style.titleSmall!.copyWith(
            //           color: context.scheme.outline,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            ...List.generate(
              data.orders.length,
              (index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "ORDER ID: ${data.orders[index].number}",
                      style: context.style.titleSmall,
                    ),
                  ),
                  ItemListTile(
                    title: data.orders[index].productDetails.name,
                    subtitle: data.orders[index].flexiboxData == null || data.orders[index].flexiboxData!.isEmpty
                        ? Text(data.orders[index].productDetails
                                .variation?['name'] ??
                            "")
                        : InkWell(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return FlexiboxProductsDialouge(
                                      flexiboxProductsData:
                                          data.orders[index].flexiboxData,
                                    );
                                  });
                            },
                            child: Text("View products",
                                style: context.style.bodySmall?.copyWith(
                                    decoration: TextDecoration.underline)),
                          ),
                    quantity: data.orders[index].productQuantity,
                  ),
                ],
              ),
            ),
            Divider(),

            // Card(
            //   shape: RoundedRectangleBorder(
            //     borderRadius: BorderRadius.circular(8.0),
            //     side: BorderSide(
            //       color: context.scheme.inversePrimary,
            //     ),
            //   ),
            //   color: context.scheme.primaryContainer,
            //   child: Padding(
            //     padding: const EdgeInsets.all(8.0),
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Text("Yogabar 21g", style: context.style.titleSmall),
            //         Icon(
            //           Icons.arrow_drop_down,
            //           size: 22,
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            // DeliveryInstructionCard(),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () async {
                            try {
                              await notifier.write(
                                data,
                                false,
                                "",
                              );
                              await ref.refresh(
                                  getSubscriptionCustomerDetailsProvider(
                                deliveryRouteId: deliveryRouteId,
                                scheduleId: selectedScheduleId ?? "",
                              ));
                              ref.refresh(getProductProvider(
                                  scheduleId: selectedScheduleId ?? '',
                                  date: ref.read(dateTimeRangeProvider).start));
                              ref.refresh(subscriptionScheduleProvider);

                              context.message("Order completed");
                              context.pop();
                            } catch (e) {
                              context.error(e);
                            }
                          },
                          child: LoadingButtonTextWrapper(
                            loading: state.loading,
                            child: Text(
                              labels.completeOrder,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        onPressed: () async {
                          showModalBottomSheet(
                              context: context,
                              builder: (context) => CancelOrderBottomSheet(
                                    scheduleId: selectedScheduleId,
                                    subscriptionCustomer: data,
                                    deliveryRouteId: deliveryRouteId,
                                  ));
                        },
                        child: Text(labels.cancelOrder,
                            style: context.style.titleSmall!.copyWith(
                              decoration: TextDecoration.underline,
                            ))),
                    // TextButton(
                    //     onPressed: () {
                    //       Navigator.push(
                    //           context,
                    //           MaterialPageRoute(
                    //               builder: (context) => PartialDeliveryScreen(
                    //                     data: data,
                    //                     deliveryRouteId: deliveryRouteId,
                    //                     scheduleId: selectedScheduleId,
                    //                   )));
                    //     },
                    //     child: Text("Partial Delivery",
                    //         style: context.style.titleSmall!.copyWith(
                    //           decoration: TextDecoration.underline,
                    //         ))),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
