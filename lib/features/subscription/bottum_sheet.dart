import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/features/components/outlined_card.dart';
import 'package:delivery/features/subscription/widgets/product_delivery_form.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CustomBottomSheet extends HookConsumerWidget {
  const CustomBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Bottles to be collected",
                    style: context.style.titleSmall),
                Text("2", style: context.style.titleSmall),
              ],
            ),
          ),
          CustomTextIconTile(
            text: 'Confirm bottle collection',
            icon: Icons.check_circle_outline_sharp,
            isFilledBackground: false,
          ),
          OutlinedCard(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextIconTile(
                    text: 'Partial Pickup',
                    icon: Icons.check_circle_outline_sharp,
                    isFilledBackground: true,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text('Total bottle', style: context.style.titleSmall),
                          SizedBox(height: 8),
                          Container(
                            width: 150,
                            height: 30,
                            color: customGreen.withOpacity(0.3),
                            child: Center(
                              child: Text('3', style: context.style.titleSmall),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Collected', style: context.style.titleSmall),
                          SizedBox(height: 8),
                          Container(
                            width: 150,
                            height: 30,
                            color: customGreen.withOpacity(0.3),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 13.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '2',
                                      style: context.style.titleSmall,
                                    ),
                                    Icon(Icons.arrow_drop_down),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text('Reason for Partial Delivery',
                      style: context.style.bodySmall),
                  Row(children: [
                    Expanded(child: BuildRasonRow(text: 'Bottle Damaged')),
                    Expanded(child: BuildRasonRow(text: 'Bottle In use')),
                  ]),
                  Row(children: [
                    Expanded(
                        child: BuildRasonRow(text: 'ReportIndividualIssue')),
                    Expanded(child: BuildRasonRow(text: 'Other')),
                  ]),
                  SizedBox(height: 16),
                  Text('500ml Bottle', style: context.style.bodySmall),
                  Row(children: [
                    Expanded(child: BuildRasonRow(text: 'Bottle Damaged')),
                    Expanded(child: BuildRasonRow(text: 'Bottle In use')),
                  ]),
                  Row(children: [
                    Expanded(child: BuildRasonRow(text: 'Other')),
                  ]),
                  Divider(),
                  SizedBox(height: 16),
                  Text('500ml Bottle', style: context.style.bodySmall),
                  Row(children: [
                    Expanded(child: BuildRasonRow(text: 'Bottle Damaged')),
                    Expanded(child: BuildRasonRow(text: 'Bottle In use')),
                  ]),
                  Row(children: [
                    Expanded(child: BuildRasonRow(text: 'Other')),
                  ]),
                ],
              ),
            ),
          ),
          CustomTextIconTile(
            text: 'Report an issue',
            icon: Icons.check_circle_outline_sharp,
            isFilledBackground: false,
          ),
          const SizedBox(height: 8),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                    child:
                        FilledButton(onPressed: () {}, child: Text('Submit'))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BuildRasonRow extends StatelessWidget {
  final String text;
  const BuildRasonRow({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: Row(
                  children: [
                    Icon(Icons.circle_outlined, color: customGreen, size: 22),
                    SizedBox(width: 8),
                    Text(text, style: context.style.bodySmall),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
