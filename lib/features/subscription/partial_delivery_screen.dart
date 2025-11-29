import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/features/subscription/providers/get_subscription_customer_provider.dart';
import 'package:delivery/features/subscription/providers/write_subscription_order_provider.dart';
import 'package:delivery/features/subscription/widgets/admin_note_card.dart';
import 'package:delivery/features/subscription/widgets/customer_info_card.dart';
import 'package:delivery/features/subscription/widgets/product_delivery_form.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PartialDeliveryScreen extends HookConsumerWidget {
  final SubscriptionCustomerData data;
  final String deliveryRouteId;
  final String scheduleId;
  const PartialDeliveryScreen(
      {super.key,
      required this.data,
      required this.deliveryRouteId,
      required this.scheduleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final provider = writeSubscriptionOrderProviderProvider();
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final isEditing = useState<List<bool>>(
        List.generate(data.orders.length, (index) => false));
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomerInfoCard(
              address: data.customerAddress.copyWith(
                mobile: data.customerAddress.receiverMobileNumber?.crim ?? data.customerAddress.mobile.crim ?? data.customerData.phone
              ),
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
            //AdminNoteCard(),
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
                  GestureDetector(
                    onTap: () {
                      print(isEditing.value[index]);
                    },
                    child: ProductDeliveryForm(
                      isEditing: isEditing.value,
                      index: index,
                      onPressedCallback: () {
                        isEditing.value[index] = !isEditing.value[index];
                        isEditing.value = [...isEditing.value];
                        // notifier.parialDeliveryChanged(
                        //     !isEditing.value[index], index);
                      },
                      quantity: data.orders[index].productQuantity,
                      subscriptionCustomerData: data,
                    ),
                  ),
                ],
              ),
            ),
            Divider(),

            // DeliveryInstructionCard(),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0).copyWith(),
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () async {
                            try {
                              await notifier.writePartilDelivery(
                                data,
                              );
                              await ref.refresh(
                                  getSubscriptionCustomerDetailsProvider(
                                deliveryRouteId: deliveryRouteId,
                                scheduleId: scheduleId ?? "",
                              ));
                              await ref.refresh(
                                getProductProvider(
                                    scheduleId:
                                        ref.read(selectedScheduleIdProvider) ??
                                            "",
                                    date: DateTime.now()),
                              );
                              context.push('/deliveryScreen',
                                  extra: deliveryRouteId);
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}
