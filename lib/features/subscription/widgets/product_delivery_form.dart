import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/features/components/outlined_card.dart';
import 'package:delivery/features/components/svg_icon.dart';
import 'package:delivery/features/subscription/providers/write_subscription_order_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProductDeliveryForm extends HookConsumerWidget {
  final num quantity;
  final List<bool> isEditing;
  final int index;
  final SubscriptionCustomerData subscriptionCustomerData;
  final void Function() onPressedCallback;
  ProductDeliveryForm(
      {super.key,
      required this.subscriptionCustomerData,
      required this.isEditing,
      required this.index,
      required this.onPressedCallback,
      required this.quantity});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final isEditing = useState(true);
    final selectedReason = useState<String?>(null);
    final otherReasonController = useTextEditingController();
    final provider = writeSubscriptionOrderProviderProvider();
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    // print("isEditing: $isEditing");
    final selectedQuantity = useState(quantity);
    return Column(
      children: [
        // Padding(
        //   padding: const EdgeInsets.all(16.0),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //       // Text("Bottles to be collected", style: context.style.titleSmall),
        //       // Text("2", style: context.style.titleSmall),
        //     ],
        //   ),
        // ),
        // CustomTextIconTile(
        //   text: 'Confirm bottle collection',
        //   icon: Icons.check_circle_outline_sharp,
        //   isFilledBackground: false,
        // ),
        OutlinedCard(
          child: Padding(
            padding: const EdgeInsets.all(8.0).copyWith(top: 0, bottom: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextIconTile(
                  text: 'Partial Pickup',
                  icon: Icons.check_circle_outline_sharp,
                  isFilledBackground: true,
                ),
                Row(
                  children: [
                    OutlinedCard(
                      child: Container(
                        // "assets/image 1.png",
                        width: 50,
                        height: 60,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subscriptionCustomerData
                                .orders[index].productDetails.name,
                            style: context.style.titleSmall,
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Text('350g',
                                  style: context.style.titleSmall!.copyWith(
                                    color: context.scheme.outline,
                                  )),
                              Spacer(),
                              Text('${quantity} Qty',
                                  style: context.style.titleSmall!.copyWith(
                                    color: context.scheme.outline,
                                  )),
                              SizedBox(width: 2),
                              // GestureDetector(
                              //   onTap: () {
                              //     // showDialog(
                              //     //   context: context,
                              //     //   builder: (BuildContext context) {
                              //     //     return AddCashDialog();
                              //     //   },
                              //     // );
                              //     onPressedCallback();
                              //   },
                              //   child: SvgIcon(
                              //     "assets/edit_icon.svg",
                              //     size: 16,
                              //   ),
                              // ),
                              IconButton(
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                  onPressed: onPressedCallback,
                                  icon: SvgIcon("assets/edit_icon.svg",
                                      size: 16)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                isEditing[index] == false
                    ? SizedBox()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Total Qty',
                                            style: context.style.titleSmall,
                                          ),
                                          SizedBox(height: 4),
                                          Container(
                                            width: 150,
                                            height: 40,
                                            color: customGreen.withOpacity(0.3),
                                            child: Center(
                                              child: Text(
                                                quantity.toString(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 16,
                                        width: 16,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            'Delivery Qty',
                                            style: context.style.titleSmall,
                                          ),
                                          SizedBox(height: 4),
                                          Container(
                                            width: 150,
                                            height: 40,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 13.0),
                                            decoration: BoxDecoration(
                                              color:
                                                  customGreen.withOpacity(0.3),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: DropdownButton<int>(
                                              value: selectedQuantity.value
                                                  .toInt(),
                                              isExpanded: true,
                                              underline:
                                                  SizedBox(), // Remove default underline
                                              icon: Icon(Icons.arrow_drop_down),
                                              items: List.generate(
                                                  quantity.toInt() + 1,
                                                  (index) {
                                                return DropdownMenuItem<int>(
                                                  value: index,
                                                  child: Text(
                                                    index.toString(),
                                                    style: context
                                                        .style.titleSmall,
                                                  ),
                                                );
                                              }),
                                              onChanged: (value) {
                                                if (value != null) {
                                                  selectedQuantity.value =
                                                      value;
                                                  notifier
                                                      .deliveredQuantityChanged(
                                                    subscriptionCustomerData,
                                                    index,
                                                    value,
                                                  );
                                                  // print(
                                                  //     "selectedQuantity: $value");
                                                  // notifier
                                                  //     .deliveryQuantityChanged(
                                                  //         value,
                                                  //         index,
                                                  //         subscriptionCustomerData
                                                  //             .orders[index]
                                                  //             .orderId);
                                                }
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  // ... Other widgets here
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Reason for Partial Delivery',
                            style: context.style.bodyMedium,
                          ),
                          SizedBox(height: 8),
                          // Row(
                          //   children: [
                          //     Icon(Icons.circle_outlined,
                          //         color: customGreen, size: 22),
                          //     SizedBox(width: 4),
                          //     Text(
                          //       'Product Damaged',
                          //       style: context.style.bodySmall,
                          //     ),
                          //     SizedBox(width: 10),
                          //     Icon(Icons.circle_outlined,
                          //         color: customGreen, size: 22),
                          //     SizedBox(width: 4),
                          //     Text(
                          //       'Customer Rejected',
                          //       style: context.style.bodySmall,
                          //     ),
                          //     SizedBox(width: 10),
                          //   ],
                          // ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RadioListTile<String>(
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                contentPadding: EdgeInsets.symmetric(
                                    vertical:
                                        0), // Set minimal vertical padding
                                visualDensity: VisualDensity
                                    .compact, // Reduce vertical space between items
                                dense: true, // Compact list tile
                                value: "Product Damaged",
                                groupValue: selectedReason.value,
                                onChanged: (value) {
                                  selectedReason.value = value;
                                  notifier.reasonChanged(index, value!);
                                },
                                title: Text(
                                  "Product Damaged",
                                  style: context.style.bodySmall,
                                ),
                              ),
                              RadioListTile<String>(
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                contentPadding: EdgeInsets.symmetric(
                                    vertical:
                                        0), // Set minimal vertical padding
                                visualDensity: VisualDensity
                                    .compact, // Reduce vertical space between items
                                dense: true, // Compact list tile
                                value: 'Customer Rejected',
                                groupValue: selectedReason.value,
                                onChanged: (value) {
                                  selectedReason.value = value;
                                  notifier.reasonChanged(index, value!);
                                },
                                title: Text(
                                  'Customer Rejected',
                                  style: context.style.bodySmall,
                                ),
                              ),
                              SizedBox(height: 8), // Maintain space if needed
                              RadioListTile<String>(
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                contentPadding: EdgeInsets.symmetric(
                                    vertical:
                                        0), // Set minimal vertical padding
                                visualDensity: VisualDensity
                                    .compact, // Reduce vertical space between items
                                dense: true, // Compact list tile
                                value: "Other",
                                groupValue: selectedReason.value,
                                onChanged: (value) {
                                  selectedReason.value = value;
                                  // notifier.reasonChanged(index, value!);
                                },
                                title: Text(
                                  "Other",
                                  style: context.style.bodySmall,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          if (selectedReason.value == 'Other') ...[
                            SizedBox(height: 8),
                            TextFormField(
                              onChanged: (value) {
                                notifier.reasonChanged(index, value!);
                              },
                              maxLines: 3,
                              controller: otherReasonController,
                              decoration: InputDecoration(
                                hintText: 'Enter other reason',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ],
                        ],
                      )
              ],
            ),
          ),
        ),
        // CustomTextIconTile(
        //   text: 'Report an issue',
        //   icon: Icons.check_circle_outline_sharp,
        //   isFilledBackground: false,
        // ),
      ],
    );
  }
}

class CustomTextIconTile extends StatelessWidget {
  const CustomTextIconTile({
    super.key,
    required this.text,
    required this.icon,
    required this.isFilledBackground,
  });
  final String text;
  final IconData icon;
  final bool isFilledBackground;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(
          color: isFilledBackground
              ? context.scheme.primaryContainer
              : context.scheme.outlineVariant,
        ),
      ),
      color: isFilledBackground
          ? context.scheme.primaryContainer.withOpacity(0.7)
          : context.scheme.background,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: context.style.titleSmall),
            Icon(
              icon,
              color: customGreen,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
