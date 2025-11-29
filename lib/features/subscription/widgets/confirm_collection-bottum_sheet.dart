import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/features/subscription/widgets/product_delivery_form.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ConfirmCollectionBottumSheet extends HookConsumerWidget {
  const ConfirmCollectionBottumSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Bottles to be collected",
                    style: context.style.titleSmall),
                Text("2", style: context.style.titleSmall),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                SizedBox(
                    width: 100,
                    height: 50,
                    child:
                        OutlinedButton(onPressed: () {}, child: Text('500ml'))),
                SizedBox(width: 8),
                SizedBox(
                    width: 100,
                    height: 50,
                    child:
                        OutlinedButton(onPressed: () {}, child: Text('500ml'))),
              ],
            ),
            CustomTextIconTile(
              text: 'Confirm bottle collection',
              icon: Icons.check_circle_outline_sharp,
              isFilledBackground: false,
            ),
            CustomTextIconTile(
              text: 'Partial Pickup',
              icon: Icons.check_circle_outline_sharp,
              isFilledBackground: false,
            ),
            CustomTextIconTile(
              text: 'Report an issue',
              icon: Icons.check_circle_outline_sharp,
              isFilledBackground: false,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                      child: FilledButton(
                          onPressed: () {}, child: Text('Confirm'))),
                ],
              ),
            ),
          ],
        ),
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
