import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class OrderSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(
              color: context.scheme.inversePrimary,
            ),
          ),
          color: context.scheme.primaryContainer,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 22.0, vertical: 8.0),
            child: Row(
              children: [
                Text("Cash load +", style: context.style.titleSmall),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
