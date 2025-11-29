import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PickupPoint extends StatelessWidget {
  final String address;
  final double latitude;
  final double longitude;
  const PickupPoint(
      {super.key,
      required this.address,
      required this.latitude,
      required this.longitude});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pickup point',
                  style: context.style.titleMedium,
                ),
                SizedBox(height: 8.0),
                Text(
                  address,
                  style: context.style.bodyMedium!.copyWith(
                    color: context.scheme.outline,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(CupertinoIcons.location, color: customGreen, size: 24.0),
            onPressed: () {
              context.launchMapRoute(latitude, longitude);
            },
          ),
        ],
      ),
    );
  }
}
