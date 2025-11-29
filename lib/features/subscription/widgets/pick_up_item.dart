import 'package:cached_network_image/cached_network_image.dart';
import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class PickupItem extends StatelessWidget {
  final bool showCheckbox;
  final String imageUrl;
  final String title;
  final num quantity;
  final Widget size; // Changed from String to Widget for flexibility
  final bool checked;
  final Function(bool) onChecked;
  final bool showInvel; // New parameter to control Invel visibility

  PickupItem({
    this.showCheckbox = true,
    required this.imageUrl,
    required this.title,
    required this.quantity,
    required this.size,
    required this.checked,
    required this.onChecked,
    this.showInvel = false, // Default to false
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.0), // Spacing between items
        decoration: BoxDecoration(
          border:
              Border.all(color: Colors.grey.shade300), // Border around the item
          borderRadius:
              BorderRadius.circular(8.0), // Rounded corners for the border
          color: Colors.white, // Background color for the item
        ),
        child: Column(
          children: [
            ListTile(
              onTap: () {
                onChecked.call(!checked);
              },
              leading: CachedNetworkImage(
                imageUrl: imageUrl,
                imageBuilder: (context, imageProvider) => Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
              title: Text(
                title,
                style: context.style.titleSmall,
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  size, // Now accepts any Widget (Text, Row, etc.)
                  if (showInvel) // Conditionally show Invel
                    Container(
                      margin: EdgeInsets.only(top: 4),
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.orange[100],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'Invel',
                        style: TextStyle(
                          color: Colors.orange[800],
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$quantity', style: context.style.titleSmall!),
                  Text(' Qty',
                      style: context.style.titleSmall!
                          .copyWith(color: context.scheme.outline)),
                  if (showCheckbox)
                    Checkbox(
                      side: BorderSide(color: customGreen),
                      value: checked,
                      onChanged: (value) {
                        onChecked.call(value!);
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
