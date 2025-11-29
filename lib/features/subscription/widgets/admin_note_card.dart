import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class AdminNoteCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(
          color: context.scheme.inversePrimary,
        ),
      ),
      color: context.scheme.primaryContainer.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Text("Admin Note :", style: context.style.titleSmall),
            Expanded(
              child: FittedBox(
                child: Text(
                  "Maintain clear communication with customers",
                  style: context.style.bodyMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
