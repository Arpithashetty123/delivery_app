import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class OrderStatusLabel extends StatelessWidget {
  const OrderStatusLabel({super.key, required this.status});
  final DeliveryStatus status;
  @override
  Widget build(BuildContext context) {
    final labels = context.labels;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.circle,
          color: status == DeliveryStatus.rescheduled
              ? Colors.amber
              : [
                  DeliveryStatus.outForDelivery,
                  DeliveryStatus.delivered,
                  DeliveryStatus.assignedForDelivery,
                ].contains(status)
                  ? Colors.lightGreen
                  : [DeliveryStatus.cancelled]
                          .contains(status)
                      ? Colors.grey
                      : Colors.red,
          size: 16,
        ),
        const SizedBox(
          width: 4,
        ),
        Text(
          status.name.capLabel,
          style: context.style.labelMedium,
        ),
      ],
    );
  }
}
