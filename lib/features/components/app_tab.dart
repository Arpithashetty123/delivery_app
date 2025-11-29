import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class AppTab extends StatelessWidget {
  const AppTab({
    super.key,
    this.count,
    required this.label,
    required this.selected,
    this.curveLeft = false,
    this.curveRight = false,
    this.onTap,
  });

  final String label;
  final int? count;
  final bool selected;
  final bool curveLeft;
  final bool curveRight;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final labels = context.labels;

    return Container(
      height: 40,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: selected ? context.scheme.primary : null,
        border: selected
            ? null
            : Border.all(
                color: context.scheme.outlineVariant,
              ),
        borderRadius: BorderRadius.only(
          topLeft: curveLeft ? const Radius.circular(6) : Radius.zero,
          bottomLeft: curveLeft ? const Radius.circular(6) : Radius.zero,
          topRight: curveRight ? const Radius.circular(6) : Radius.zero,
          bottomRight: curveRight ? const Radius.circular(6) : Radius.zero,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected
                    ? context.scheme.onPrimary
                    : context.scheme.primary,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 10,
                backgroundColor: context.scheme.tertiary,
                foregroundColor: context.scheme.onTertiary,
                child: Text(
                  "$count",
                  style: const TextStyle(
                    fontSize: 10,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
