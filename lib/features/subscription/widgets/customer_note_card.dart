import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class CustomerNoteCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(
          color: context.scheme.inversePrimary,
        ),
      ),
      color: context.scheme.primaryContainer.withOpacity(0.45),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Customer note", style: context.style.titleSmall),
            Text("view", style: context.style.titleSmall),
          ],
        ),
      ),
    );
  }
}
