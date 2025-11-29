import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderAnalyticsCard extends StatelessWidget {
  const OrderAnalyticsCard(
      {super.key,
      required this.entry1,
      required this.entry2,
      required this.title,
      this.onTap,
      required this.asset});

  final String title;
  final MapEntry<String, int> entry1;
  final MapEntry<String, int> entry2;
  final void Function(int? index)? onTap;
  final String asset;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(null),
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
                          title,
                          style: context.style.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${entry1.value + entry2.value}',
                          style: context.style.displaySmall,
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
                        onTap?.call(0);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              '${entry1.value}',
                              style: context.style.headlineMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              entry1.key,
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
                        onTap?.call(1);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              '${entry2.value}',
                              style: context.style.headlineMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              entry2.key,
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
    );
  }
}
