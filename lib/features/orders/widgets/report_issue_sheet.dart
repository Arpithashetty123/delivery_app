import 'package:delivery/core/enums/reasons.dart';
import 'package:delivery/core/models/order.dart';
import 'package:delivery/features/orders/widgets/updater_widget.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/complete_notifier_provider.dart';

class ReportIssueSheet extends HookConsumerWidget {
  const ReportIssueSheet(
      {super.key, required this.provider, required this.order});

  final CompleteOrderNotifierProvider provider;
  // final bool allreasons;

  final Order order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;

    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);

    final update = state.data.orders.firstWhere(
      (element) => element.id == order.id,
    );

    useEffect(() {
      Future.delayed(
        Duration.zero,
        () {
          if (update.reason == null) {
            notifier.reasonChanged(
              order.id,
              ReportAnIssue.damaged.name,
            );
          }
        },
      );
      return () {};
    }, []);

    final reason = ReportAnIssue.values.firstWhere((e)=> e.name == update.reason,orElse: () => ReportAnIssue.other);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0)
            .copyWith(top: 32)
            .copyWith(bottom: 16 + context.viewInsets.bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Report Issue",
              style: context.style.titleMedium,
            ),
            UpdaterWidget<ReportAnIssue>(
              reasons: const [
                // if (allreasons) ReportAnIssue.damaged,
                ReportAnIssue.customerUnavailable,
                ReportAnIssue.other,
              ],
              reasonLabel: (t) => t.name.capLabel,
              comment: update.reason,
              commentChanged: reason == ReportAnIssue.other
                   ?(v) {
                      notifier.reasonChanged(update.id, v);
                    }
                  : null,
              selectedReason: reason,
              reasonChanged: (value) {
                notifier.reasonChanged(update.id, value!.name);
              },
              commentAutoFocus: true,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () async {
                Navigator.pop(context,true);
              },
              child: Text(
                labels.update,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
