import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/components/async_widget.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/subscription/providers/get_subscription_customer_provider.dart';
import 'package:delivery/features/subscription/subscription_order_details_page.dart';
import 'package:delivery/features/subscription/widgets/delivery_card.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DeliveryScreen extends HookConsumerWidget {
  final String deliveryRouteId;

  DeliveryScreen({
    super.key,
    required this.deliveryRouteId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedScheduleId = ref.watch(selectedScheduleIdProvider);
    final reorderedList = useState<List<dynamic>>([]);
    final deliveryData = ref.watch(getSubscriptionCustomerDetailsProvider(
      deliveryRouteId: deliveryRouteId,
      scheduleId: selectedScheduleId ?? "",
    ));

    return Scaffold(
      appBar: AppBar(
        title: Text('Delivery'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Check if data is empty using the provider value
            deliveryData.when(
              data: (data) {
                if (data.isEmpty) {
                  context.go('/subscription');
                } else {
                  context.pop();
                }
              },
              loading: () => context.pop(), // Default to pop if still loading
              error: (_, __) => context.pop(), // Default to pop if error
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: AsyncWidget(
          value: deliveryData,
          data: (data) {
            reorderedList.value = data;

            return data.isEmpty
                ? Column(
                    children: [
                      SvgPicture.asset(IconAssets.noDelivery),
                      Center(
                        child: Text(
                          'No Deliveries Pending',
                          style: context.style.labelLarge,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "You have completed all the deliveries for this route",
                        style: context.style.labelMedium,
                      ),
                    ],
                  )
                : ReorderableListView.builder(
                    onReorder: (oldIndex, newIndex) {
                      if (newIndex > oldIndex) newIndex -= 1;
                      final item = reorderedList.value.removeAt(oldIndex);
                      reorderedList.value.insert(newIndex, item);
                      if (newIndex != null) {
                        WidgetsBinding.instance.addPostFrameCallback((_) async {
                          await ref
                              .read(subscriptionRepositoryProvider)
                              .updateIndex(
                                ref.read(selectedProvider)!.storeId,
                                data[newIndex].customerAddress.id,
                                newIndex + 1,
                              );
                        });
                      }
                    },
                    itemCount: reorderedList.value.length,
                    itemBuilder: (context, index) {
                      final item = reorderedList.value[index];
                      return GestureDetector(
                        key: ValueKey(item),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SubscriptionOrderDetailsPage(
                                data: item,
                                selectedScheduleId: selectedScheduleId ?? "",
                                deliveryRouteId: deliveryRouteId,
                              ),
                            ),
                          );
                        },
                        child: DeliveryCard(
                          key: ValueKey(item),
                          index: index + 1,
                          name: item.customerAddress.name,
                          lat: double.parse(item.customerAddress.lat ?? "0.0"),
                          long: double.parse(item.customerAddress.lng ?? "0.0"),
                          mobile: item.customerAddress.mobile,
                        ),
                      );
                    },
                  );
          },
        ),
      ),
    );
  }
}