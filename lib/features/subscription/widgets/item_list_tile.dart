import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ItemListTile extends StatelessWidget {
  final String title;
  final num quantity;
  final String? image;
    final Widget subtitle; 


  const ItemListTile(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.quantity,
      this.image});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.scheme.onPrimary,
      child: ListTile(
        leading: Container(
          width: 40,
          height: 50,
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
          ),
          decoration: BoxDecoration(
            color: context.scheme.primaryContainer,
            border: Border.all(
              color: context.scheme.outlineVariant,
            ),
          ),
          child: SvgPicture.asset(
            image ?? "",
            width: 10,
            height: 20,
          ),
        ),
        title: Text(
          title,
          style: context.style.titleSmall,
        ),
        subtitle: subtitle,
        
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(quantity.toString(), style: context.style.titleSmall!),
            Text('Qty',
                style: context.style.titleSmall!
                    .copyWith(color: context.scheme.outline)),
          ],
        ),
      ),
    );
  }
}
