import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class Dot extends StatelessWidget {
  const Dot({super.key,this.color});

  final Color? color;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 4,
      backgroundColor: color?? context.scheme.tertiary,
    );
  }
}
