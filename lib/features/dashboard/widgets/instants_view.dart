// ignore_for_file: unused_result

import 'package:delivery/features/auth/providers/settings_provider.dart';
import 'package:delivery/features/components/async_widget.dart';
import 'package:delivery/features/dashboard/providers/instant_statitics_provider.dart';
import 'package:delivery/features/dashboard/providers/live_order_inital_provider.dart';
import 'package:delivery/features/dashboard/widgets/date_range_widget.dart';
import 'package:delivery/features/dashboard/widgets/order_analytics_card.dart';
import 'package:delivery/features/orders/orders_page.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/dates.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final liveOrderIdsProvider = StateProvider<List<String>>((ref) => []);

final dateTimeRangeProvider = StateProvider<DateTimeRange>(
  (ref) => DateTimeRange(
    start: Dates.today,
    end: Dates.today,
  ),
);

class InstantsView extends HookConsumerWidget {
  const InstantsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final dateRange = ref.watch(dateTimeRangeProvider);
    final dateRangeNotifier = ref.read(dateTimeRangeProvider.notifier);

    // Watch liveOrderInitialProvider to get AsyncValue
    final liveOrderAsync = ref.watch(liveOrderInitailProvider);

    // Update liveOrderIdsProvider when liveOrderAsync changes
    useEffect(() {
      liveOrderAsync.whenData((orders) {
        final ids = orders.data.orderIds.map((o) => o).toList();
        ref.read(liveOrderIdsProvider.notifier).state = ids;
      });
      return null;
    }, [liveOrderAsync]);

    // Watch instant statistics provider
    final statsProvider =
        instantStatiticsProvider(dateRange.start, dateRange.end);
    final instantStatsAsync = ref.watch(statsProvider);

    // Refresh function with Future<void> return type
    Future<void> refresh() async {
      ref.invalidate(statsProvider);
      ref.invalidate(liveOrderInitailProvider);
    }

    // Handle app lifecycle state changes
    useOnAppLifecycleStateChange((previous, current) {
      if (previous != null &&
          [
            AppLifecycleState.detached,
            AppLifecycleState.inactive,
            AppLifecycleState.paused,
          ].contains(previous) &&
          current == AppLifecycleState.resumed) {
        refresh();
      }
    });

    // Initial refresh when widget is mounted
    useEffect(() {
      refresh();
      return null;
    }, []);

    // Navigation to orders page
    Future<void> goToOrders(bool completed, [int? index]) async {
      await context.push(
        '/orders',
        extra: OrdersPageArgs(
          completed: completed,
          index: index,
          from: dateRange.start,
          to: dateRange.end,
        ),
      );
      refresh();
    }

    return Column(
      children: [
        Material(
          color: context.scheme.primary,
          child: Padding(
            padding: const EdgeInsets.all(16.0).copyWith(bottom: 32),
            child: Material(
              borderRadius: BorderRadius.circular(4),
              color: context.scheme.surface,
              child: DateRangeWidget(
                value: (from: dateRange.start, to: dateRange.end),
                onChanged: (value) {
                  dateRangeNotifier.state = DateTimeRange(
                    start: value.from,
                    end: value.to,
                  );
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: refresh, // Now compatible with RefreshCallback
            child: AsyncWidget(
              value: instantStatsAsync,
              onRefresh: () => ref.invalidate(statsProvider),
              data: (data) => ListView(
                padding: const EdgeInsets.all(8),
                children: [
                  OrderAnalyticsCard(
                    title: labels.pendingOrders,
                    entry1: MapEntry(labels.assigned, data.assigned),
                    entry2:
                        MapEntry(labels.outForDelivery, data.outForDelivery),
                    onTap: (index) => goToOrders(false, index),
                    asset: Assets.instantPending,
                  ),
                  OrderAnalyticsCard(
                    title: labels.completedOrders,
                    entry1: MapEntry(labels.delivered, data.delivered),
                    entry2: MapEntry(labels.cancelled, data.cancelled),
                    onTap: (index) async {
                      await goToOrders(true, index);
                      ref.invalidate(addonSettingsProvider);
                    },
                    asset: Assets.instantDone,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FilledButton.tonal(
                      onPressed: () {
                        // Implement navigation or logic here
                      },
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(labels.cashInHand),
                          const Spacer(),
                          Text(data.cashInHand.asRupee(ref)),
                          const Icon(Icons.navigate_next_rounded),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
