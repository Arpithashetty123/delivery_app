// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: unused_result

import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/features/components/app_tab.dart';
import 'package:delivery/features/components/async_widget.dart';
import 'package:delivery/features/orders/providers/order_group_metadatas_provider.dart';
import 'package:delivery/features/orders/widgets/order_card.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class OrdersPageArgs {
  final bool completed;
  final int? index;
  final DateTime from;
  final DateTime to;
  OrdersPageArgs({
    required this.completed,
    required this.index,
    required this.from,
    required this.to,
  });
}

class OrdersPage extends HookConsumerWidget {
  const OrdersPage({super.key, required this.args});

  static const route = "/orders";

  final OrdersPageArgs args;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;

    final statuses = args.completed
        ? [
            DeliveryStatus.delivered,
            DeliveryStatus.cancelled,
          ]
        : [
            DeliveryStatus.assignedForDelivery,
            DeliveryStatus.outForDelivery,
          ];

    final selected =
        useState(args.index != null ? statuses[args.index!] : statuses.first);

    final provider =
        orderGroupMetadatasProvider(selected.value, args.from, args.to);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          args.completed ? labels.completedOrders : labels.pendingOrders,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: statuses
                  .map(
                    (e) => Expanded(
                      child: AppTab(
                        label: {
                              DeliveryStatus.assignedForDelivery: labels.assigned,
                              DeliveryStatus.outForDelivery:
                                  labels.outForDelivery,
                              DeliveryStatus.cancelled: labels.cancelled,
                              DeliveryStatus.delivered: labels.delivered
                            }[e] ??
                            "",
                        selected: e == selected.value,
                        curveLeft: e == statuses.first,
                        curveRight: e == statuses.last,
                        count: ref
                            .watch(orderGroupMetadatasProvider(
                                e, args.from, args.to))
                            .asData
                            ?.value
                            .length,
                        onTap: () {
                          selected.value = e;
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.refresh(provider);
              },
              child: AsyncWidget(
                value: ref.watch(provider),
                data: (data) => data.isEmpty
                    ? Center(
                        child: Text(
                          'No orders available!',
                          style: context.style.titleLarge!
                              .copyWith(color: context.scheme.outlineVariant),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(8),
                        children: data
                            .map(
                              (e) => Column(
                                children: [
                                  ...e.orders.map(
                                    (order) => OrderCard(
                                      order: order,
                                      args: args,
                                      group: e,
                                      onBack: () {
                                        for (var status in statuses) {
                                          ref.refresh(
                                              orderGroupMetadatasProvider(
                                                  status, args.from, args.to));
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .toList(),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
