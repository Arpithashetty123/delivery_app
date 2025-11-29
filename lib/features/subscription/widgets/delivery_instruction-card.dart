import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';

class DeliveryInstructionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isExpanded = useState<bool>;
    return Column(
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(
              color: context.scheme.inversePrimary,
            ),
          ),
          color: context.scheme.primaryContainer,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Toned Fresh Milk", style: context.style.titleSmall),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_drop_down,
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),
              isExpanded == false
                  ? SizedBox()
                  : Column(
                      children: [
                        Divider(
                          thickness: 1,
                          height: 0,
                          color: context.scheme.outlineVariant,
                        ),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                            side: BorderSide(
                              color: context.scheme.inversePrimary,
                            ),
                          ),
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Leave at Doorstep",
                                    style: context.style.titleSmall),
                                SizedBox(height: 8),
                                Text(
                                    "Please leave the package at the doorstep of the recipient's address. No need to ring the doorbell or knock.",
                                    style: context.style.bodyMedium!.copyWith(
                                      color: context.scheme.outline,
                                    ))
                              ],
                            ),
                          ),
                        )
                      ],
                    )
            ],
          ),
        ),
        SizedBox(height: 8),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(
              color: context.scheme.inversePrimary,
            ),
          ),
          color: context.scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                SvgPicture.asset(IconAssets.bottle),
                SizedBox(width: 8),
                Text("Bottle to be Collected", style: context.style.titleSmall),
                Spacer(),
                Icon(
                  Icons.arrow_drop_down,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
