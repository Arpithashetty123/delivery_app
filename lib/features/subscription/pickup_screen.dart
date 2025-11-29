import 'package:delivery/core/models/subscription_product_data.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/providers/subscription_schedule_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/subscription/proceed_to_delivery_screen.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/features/subscription/widgets/pick_up_item.dart';
import 'package:delivery/features/subscription/widgets/pickup_point.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PickupScreen extends HookConsumerWidget {
  @override
  final SubscriptionProductData productData;

  PickupScreen({super.key, required this.productData});

  Widget build(BuildContext context, WidgetRef ref) {
    final loading = useState<bool>(false);
    final selectedScheduleId = ref.watch(selectedScheduleIdProvider);
    final selectedProductIds = useState<List<String>>([]);
    final selectedOrderIds = useState<List<String>>([]);

    // Check if all products are already picked
    final allProductsPicked = productData.uniqueProducts.every((product) =>
        product.orders!.every((order) => order.productPicked == true));



    return Scaffold(
      appBar: AppBar(
        title: Text('Pickup'),
        leading: BackButton(
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          PickupPoint(
            address: productData.pickupPoints.address,
            latitude: productData.pickupPoints.coordinates.lat,
            longitude: productData.pickupPoints.coordinates.lng,
          ),
          Expanded(
            child: ListView(
              children: [
                ...List.generate(
                  productData.uniqueProducts.length,
                  (index) => PickupItem(
                    showCheckbox: !productData.uniqueProducts[index].orders!
                        .any((check) => check.productPicked ?? false),
                    imageUrl: productData
                            .uniqueProducts[index].itemData.images.isNotEmpty
                        ? productData.uniqueProducts[index].itemData.images[0]
                        : 'https://via.placeholder.com/50',
                    title: productData.uniqueProducts[index].itemData.name,
                    quantity:
                        productData.uniqueProducts[index].totalQuantity ?? 0,
                    size: Text(productData.uniqueProducts[index].itemData
                                .variation?.name ??
                            "", style: context.style.bodyMedium?.copyWith(color: context.scheme.outline),),
                    checked: selectedProductIds.value
                        .contains(productData.uniqueProducts[index].batchId),
                    onChecked: (isChecked) {
                      if (isChecked) {
                        selectedProductIds.value = [
                          ...selectedProductIds.value,
                          productData.uniqueProducts[index].batchId,
                        ];
                        selectedOrderIds.value = [
                          ...selectedOrderIds.value,
                          ...productData.uniqueProducts[index].orders!
                              .map((o) => o.orderId),
                        ];
                      } else {
                        selectedProductIds.value = selectedProductIds.value
                            .where((id) =>
                                id != productData.uniqueProducts[index].batchId)
                            .toList();
                        selectedOrderIds.value = selectedOrderIds.value
                            .where((orderId) => !productData
                                .uniqueProducts[index].orders!
                                .map((o) => o.orderId)
                                .contains(orderId))
                            .toList();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: 
                       () async {
                          // Get all order IDs where productPicked is true
                          final alreadyPickedOrderIds = productData.uniqueProducts
                              .expand((product) => product.orders!
                                  .where((order) => order.productPicked == true)
                                  .map((order) => order.orderId))
                              .toList();

                          // If no new selections but some products were already picked
                          if (selectedProductIds.value.isEmpty &&
                              alreadyPickedOrderIds.isNotEmpty) {
                            loading.value = true;
                            try {
                              final res = await ref
                                  .read(subscriptionRepositoryProvider)
                                  .listByIds(
                                    ref.read(selectedProvider)!.storeId,
                                    alreadyPickedOrderIds,
                                  );

                              ref.refresh(getProductProvider(
                                scheduleId: selectedScheduleId ?? '',
                                date: ref.read(dateTimeRangeProvider).start,
                              ));
                              ref.refresh(subscriptionScheduleProvider);
                              final arguments = ConfirmPickupArguments(
                                responceData: res,
                                selectedOrderIds: alreadyPickedOrderIds,
                                productData: productData,
                              );

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ConfirmPickupScreen(
                                    confirmPickupArguments: arguments,
                                  ),
                                ),
                              );
                              return;
                            } finally {
                              loading.value = false;
                            }
                          }

                          // If no selections at all (neither new nor previously picked)
                          if (selectedProductIds.value.isEmpty &&
                              alreadyPickedOrderIds.isEmpty) {
                            context.message("Please select at least one product");
                            return;
                          }

                          loading.value = true;
                          try {
                            final res = await ref
                                .read(subscriptionRepositoryProvider)
                                .listByIds(
                                  ref.read(selectedProvider)!.storeId,
                                  selectedOrderIds.value,
                                );

                            ref.refresh(getProductProvider(
                              scheduleId: selectedScheduleId ?? '',
                              date: ref.read(dateTimeRangeProvider).start,
                            ));
                            ref.refresh(subscriptionScheduleProvider);

                            final arguments = ConfirmPickupArguments(
                              responceData: res,
                              selectedOrderIds: alreadyPickedOrderIds,
                              productData: productData,
                            );

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ConfirmPickupScreen(
                                  confirmPickupArguments: arguments,
                                ),
                              ),
                            );
                          } finally {
                            loading.value = false;
                          }
                        },
                    
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    minimumSize: Size.zero,
                  ),
                  child: LoadingButtonTextWrapper(
                    loading: loading.value,
                    child: Text(
                      allProductsPicked
                          ? 'Go to Proceed to Delivery'
                          : 'Confirm Pickup',
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
