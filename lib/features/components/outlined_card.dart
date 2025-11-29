import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class OutlinedCard extends StatelessWidget {
  const OutlinedCard({
    super.key,
    this.child,
    this.margin,
    this.backgroundColor,
    this.outlineColor,
  });

  final EdgeInsets? margin;
  final Widget? child;
  final Color? backgroundColor;
  final Color? outlineColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.all(8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: backgroundColor?? context.scheme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: outlineColor?? context.scheme.outlineVariant,
        ),
      ),
      child: child,
    );
  }
}
