import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/order_group_metadata.dart';
import 'package:delivery/core/models/order_group_params.dart';
import 'package:delivery/core/models/order_metadata.dart';
import 'package:delivery/core/models/order_params.dart';
import 'package:delivery/features/components/outlined_card.dart';
import 'package:delivery/features/orders/order_page.dart';
import 'package:delivery/features/orders/orders_page.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../components/dot.dart';

class OrderCard extends ConsumerWidget {
  const OrderCard({
    super.key,
    required this.order,
    this.onBack,
    this.args,
    required this.group,
  });

  final OrderMetadata order;
  final VoidCallback? onBack;
  final OrdersPageArgs? args;
  final OrderGroupMetadata group;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    return GestureDetector(
      onTap: () async {
        await context.push(
          '/order',
          extra: OrderGroupParams(
            customerId: group.customerId,
            orders: [
              OrderParams(id: order.id, deliveryId: order.deliveryId ?? '',deliveryAt: order.deliveryId   ,deliveryType: order.deliveryType)
            ],
          ),
        );
        onBack?.call();
      },
      child: OutlinedCard(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Material(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(4),
                      bottomRight: Radius.circular(4),
                    ),
                    color: context.scheme.secondaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 16),
                      child: Row(
                        children: [
                          const Dot(),
                          const SizedBox(width: 4),
                          // Text(
                          //   labels.d,
                          //   style: context.style.bodySmall!.copyWith(
                          //       color: context.scheme.onSecondaryContainer),
                          // ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text(
                      order.paymentType.capLabel,
                      style: context.style.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('${labels.orderId}: #${order.number}'),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  order.formattedAddress,
                  style: context.style.bodySmall,
                ),
              ),
              const Divider(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 20,
                      color: context.scheme.tertiary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      labels.placedOn,
                      style: context.style.labelMedium,
                    ),
                    const Spacer(),
                    Text(
                      order.createdAt.toLocal().labelDateTime,
                      style: context.style.bodySmall,
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: 12,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 21,
                  ),
                  width: 2,
                  color: context.scheme.tertiary,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(
                      args != null && args!.completed
                          ? Icons.check_circle_outline_rounded
                          : Icons.circle_outlined,
                      size: 20,
                      color: context.scheme.tertiary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      labels.deliverBy,
                      style: context.style.labelMedium,
                    ),
                    const Spacer(),
                    Text(
                      order.deliveryAt.toLocal().labelDate,
                      style: context.style.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
