import 'package:delivery/core/enums/date_range_type.dart';
import 'package:delivery/utils/dates.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:delivery/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../utils/assets.dart';
import '../../components/svg_icon.dart';

class DateRangeWidget extends HookConsumerWidget {
  const DateRangeWidget({
    super.key,
    required this.onChanged,
    required this.value
  });

  final ({DateTime from, DateTime to}) value;
  final ValueChanged<({DateTime from, DateTime to})> onChanged;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: SvgIcon(
                    IconAssets.calendar,
                    size: 16,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      labels.fromDate,
                      style: context.style.labelSmall!
                          .copyWith(color: context.scheme.outline),
                    ),
                    Text(
                      value.from.formatDate,
                      style: context.style.bodySmall!.copyWith(
                        color: context.scheme.onSurface,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: SvgIcon(
                    IconAssets.calendar,
                    size: 16,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      labels.toDate,
                      style: context.style.labelSmall!
                          .copyWith(color: context.scheme.outline),
                    ),
                    Text(
                      value.to.formatDate,
                      style: context.style.bodySmall!.copyWith(
                        color: context.scheme.onSurface,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
              height: 32,
              child: PopupMenuButton(
                itemBuilder: (context) => DateRangeType.values
                    .map(
                      (e) => PopupMenuItem(
                        child: Text(
                          labels.labelByDateRangeType(e),
                        ),
                        onTap: () {
                          final range = Utils.getDateRangeByType(e);
                          if (range != null) {
                            onChanged(range);
                          } else {
                            Future.delayed(
                              Duration.zero,
                              () async {
                                final value = await showDateRangePicker(
                                  context: context,
                                  firstDate: DateTime(2023), 
                                  lastDate: DateTime(
                                    Dates.today.year,
                                    Dates.today.month + 2,
                                  ).subtract(
                                    const Duration(
                                      days: 1,
                                    ),
                                  ),
                                );
                                if (value != null) {
                                  onChanged((from: value.start, to: value.end));
                                }
                              },
                            );
                          }
                        },
                      ),
                    )
                    .toList(),
                child: Material(
                  color: context.scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, right: 8),
                    child: Row(
                      children: [
                        Text(
                          labels.labelByDateRangeType(
                            Utils.getTypeByDateRange(value.from, value.to),
                          ),
                          style: const TextStyle(fontSize: 12),
                        ),
                        const Icon(
                          Icons.expand_more_rounded,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              )),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
