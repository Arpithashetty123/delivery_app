// ignore_for_file: unused_result

import 'package:delivery/features/components/async_widget.dart';
import 'package:delivery/features/dashboard/providers/subscription_schedule_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_order_analytics_card.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/dates.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final dateTimeRangeProvider = StateProvider(
  (ref) => DateTimeRange(
    start: Dates.today,
    end: Dates.today,
  ),
);
final selectedScheduleIdProvider = StateProvider<String?>(
  (ref) => null,
);

class SubscriptionScheduleView extends HookConsumerWidget {
  const SubscriptionScheduleView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final state = ref.watch(dateTimeRangeProvider);
    final notifier = ref.read(dateTimeRangeProvider.notifier);

    void subscriptionDateChanged(DateTimeRange value) {
      notifier.state = value;
    }

    // final List<SubscriptionSchedule> schedule =
    //     ref.watch(subscriptionScheduleProvider).asData?.value ?? [];
    final selectedScheduleId = ref.watch(selectedScheduleIdProvider);
    // final List<SubscriptionProductData> uniqueProducts = ref
    //         .watch(GetProductProvider(
    //             date: DateTime.now(), scheduleId: schedule.first.id))
    //         .asData
    //         ?.value ??
    //     [];
    final selectedValue = useState<String?>(null);
    useEffect(() {
      ref.refresh(dateTimeRangeProvider);

      ref.refresh(getProductProvider(
          scheduleId: selectedScheduleId ?? '',
          date: ref.read(dateTimeRangeProvider).start));
      ref.refresh(subscriptionScheduleProvider);

      return null;
    }, []);

    useOnAppLifecycleStateChange((previous, current) {
      if ([
            AppLifecycleState.detached,
            AppLifecycleState.inactive,
            AppLifecycleState.paused
          ].contains(previous) &&
          current == AppLifecycleState.resumed) {
        // refresh();
      }
    });

    // useEffect(() {
    //   if (!ref.read(provider).isLoading) {
    //     refresh();
    //   }
    //   return () {};
    // }, []);

    final startDate = useState(DateTime.now());
    Future<void> refreshData() async {
      ref.refresh(subscriptionScheduleProvider);
      ref.refresh(getProductProvider(
          scheduleId: selectedScheduleId ?? '',
          date: ref.read(dateTimeRangeProvider).start));
    }

    return RefreshIndicator(
      onRefresh: () => refreshData(),
      child: SizedBox.expand(
        child: ListView(
          children: [
            Material(
              color: context.scheme.primary,
              child: Padding(
                padding: const EdgeInsets.all(16.0).copyWith(bottom: 32),
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // Ensure vertical alignment

                  children: [
                    Expanded(
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          color: context.scheme.inversePrimary,
                          borderRadius: BorderRadius.circular(08),
                        ),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.calendar_month_outlined,
                              color: context.scheme.primary,
                            ),
                            border: OutlineInputBorder(
                              // Add border here
                              borderRadius: BorderRadius.circular(08),
                            ),
                            filled: true,
                            fillColor: context.scheme.surface,
                          ),
                          value:
                              startDate.value.isToday() ? 'Today' : 'Tomorrow',
                          items: [
                            DropdownMenuItem(
                              value: 'Today',
                              child: Text('Today'),
                            ),
                            DropdownMenuItem(
                              value: 'Tomorrow',
                              child: Text('Tomorrow'),
                            ),
                          ],
                          onChanged: (String? value) {
                            if (value != null) {
                              final newDate = value == 'Today'
                                  ? DateTime.now()
                                  : DateTime.now().add(Duration(days: 1));

                              startDate.value = DateTime(
                                newDate.year,
                                newDate.month,
                                newDate.day,
                              );

                              subscriptionDateChanged(
                                DateTimeRange(
                                  start: startDate.value,
                                  end: startDate.value,
                                ),
                              );

                              ref.refresh(getProductProvider(
                                  date: ref.read(dateTimeRangeProvider).start,
                                  scheduleId: selectedScheduleId ?? ""));
                            }
                          },
                          style: TextStyle(
                            color: context.scheme.onSurface, // Text color
                          ),
                          dropdownColor:
                              context.scheme.surface, // Dropdown background
                          icon: Icon(
                            Icons.arrow_drop_down,
                            color: context.scheme.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 28),
                    Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: context.scheme.inversePrimary,
                        borderRadius: BorderRadius.circular(08),
                      ),
                      child: AsyncWidget(
                          onRefresh: () {
                            ref.refresh(subscriptionScheduleProvider);
                          },
                          value: ref.watch(subscriptionScheduleProvider),
                          data: (data) {
                            if (data.isEmpty) {
                              return SizedBox(
                                width: MediaQuery.of(context).size.width * 0.4,
                                height:
                                    MediaQuery.of(context).size.height * 0.069,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Text(
                                      'No schedule available',
                                      style: TextStyle(
                                        color: const Color.fromARGB(255, 0, 0, 0),
                                        fontSize: 14,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              );
                            }
                            if (data.isNotEmpty &&
                                selectedValue.value == null) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                ref
                                    .read(selectedScheduleIdProvider.notifier)
                                    .state = data.first.id;
                                selectedValue.value = data.first.id;
                              });
                            }
                            return SizedBox(
                              width: MediaQuery.of(context).size.width * 0.4,
                              height:
                                  MediaQuery.of(context).size.height * 0.069,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14.0,
                                ),
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  borderRadius: BorderRadius.circular(8.0),
                                  style: TextStyle(color: Colors.white),
                                  dropdownColor: context.scheme.primary,
                                  value: selectedValue.value,
                                  items:
                                      data.map<DropdownMenuItem<String>>((e) {
                                    return DropdownMenuItem<String>(
                                      value: e.id,
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 4),
                                        child: Text(
                                          e.name,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 2,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (String? newValue) {
                                    selectedValue.value = newValue;
                                    ref
                                        .read(
                                            selectedScheduleIdProvider.notifier)
                                        .state = newValue;
                                  },
                                  icon: Icon(Icons.arrow_drop_down,
                                      color: Colors.white),
                                  underline: SizedBox(),
                                ),
                              ),
                            );
                          }),
                    )
                  ],
                ),
              ),
            ),
            AsyncWidget(
              onRefresh: () {
                ref.refresh(subscriptionScheduleProvider);
              },
              value: ref.watch(getProductProvider(
                scheduleId: selectedScheduleId ?? '',
                date: ref.read(dateTimeRangeProvider).start,
              )),
              data: (data) {
                if (data == null || data.isEmpty) {
                  return SizedBox(
                    // Ensure the Center has space
                    height: MediaQuery.of(context).size.height *
                        0.6, // Adjust as needed
                    child: Center(
                      child: Text(
                        'No pending deliveries',
                        style: context.style.titleLarge!
                            .copyWith(color: context.scheme.outlineVariant),
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    ...List.generate(
                      data.length,
                      (i) => GestureDetector(
                        child: SubscriptionOrderAnalyticsCard(
                          asset: Assets.instantPending,
                          deliveryRoutesName: labels.pending,
                          pickupItemsCount: 1,
                          deliveryItemsCount: 0,
                          subscriptionProductData: data[i],
                        ),
                      ),
                    ),
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

extension on DateTime {
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}
