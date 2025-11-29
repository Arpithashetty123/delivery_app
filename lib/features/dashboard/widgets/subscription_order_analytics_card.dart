import 'package:delivery/core/models/subscription_product_data.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/subscription/proceed_to_delivery_screen.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SubscriptionOrderAnalyticsCard extends HookConsumerWidget {
  final String deliveryRoutesName;
  final int pickupItemsCount;
  final int deliveryItemsCount;
  final void Function(int? index)? onTap;
  final String asset;
  final SubscriptionProductData subscriptionProductData;
  const SubscriptionOrderAnalyticsCard(
      {super.key,
      required this.deliveryRoutesName,
      required this.pickupItemsCount,
      required this.deliveryItemsCount,
      this.onTap,
      required this.subscriptionProductData,
      required this.asset});

  // Check if all products are already picked

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        GestureDetector(
          onTap: () async {
            final allProductsPicked = subscriptionProductData.uniqueProducts
                .every((product) => product.orders!
                    .every((order) => order.productPicked == true));

            final alreadyPickedOrderIds = subscriptionProductData.uniqueProducts
                .expand((product) => product.orders!
                    .where((order) => order.productPicked == true)
                    .map((order) => order.orderId))
                .toList();

            final res =
                await ref.read(subscriptionRepositoryProvider).listByIds(
                      ref.read(selectedProvider)!.storeId,
                      alreadyPickedOrderIds,
                    );

            if (allProductsPicked) {
              // Create the arguments instance
              final arguments = ConfirmPickupArguments(
                responceData: res,
                selectedOrderIds: alreadyPickedOrderIds,
                productData: subscriptionProductData,
              );

              // Push to the ConfirmPickupScreen with the arguments
              context.push(
                '/delivery',
                extra: arguments,
              );
            } else {
              // Handle the else case, e.g., navigating to another route
              context.push(
                '/pickup',
                extra: subscriptionProductData,
              );
            }
          },
          child: Card(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              subscriptionProductData.deliveryRoutes.name,
                              style: context.style.displaySmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${subscriptionProductData.pickupPoints.address}',
                              style: context.style.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: SvgPicture.asset(asset),
                      ),
                    )
                  ],
                ),
                const Divider(height: 0),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            context.push('/pickup',
                                extra: subscriptionProductData);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  subscriptionProductData.uniqueProductCount
                                      .toString(),
                                  style: context.style.headlineMedium,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Pickup Items",
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 64,
                        color: context.scheme.outlineVariant,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            context.push('/pickup',
                                extra: subscriptionProductData);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  '${subscriptionProductData.uniqueCustomerAddressCount}',
                                  style: context.style.headlineMedium,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Delivery",
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
