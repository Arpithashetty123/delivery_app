import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/dashboard/providers/subscription_schedule_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/features/subscription/providers/get_subscription_customer_provider.dart';
import 'package:delivery/features/subscription/providers/write_subscription_order_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CancelOrderBottomSheet extends HookConsumerWidget {
  final SubscriptionCustomerData subscriptionCustomer;
  final String deliveryRouteId;
  final String? scheduleId;
  CancelOrderBottomSheet({
    super.key,
    required this.subscriptionCustomer,
    required this.deliveryRouteId,
    this.scheduleId,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = writeSubscriptionOrderProviderProvider();
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    // Hook for the selected reason state
    final selectedReason = useState<String?>(null);
    final otherReasonController = useTextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cancel Order',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          RadioListTile<String>(
            value: 'Multiple delivery attempt',
            groupValue: selectedReason.value,
            onChanged: (value) {
              selectedReason.value = value;
            },
            title: Text('Multiple delivery attempt'),
          ),
          RadioListTile<String>(
            value: 'Customer did not pay',
            groupValue: selectedReason.value,
            onChanged: (value) {
              selectedReason.value = value;
            },
            title: Text('Customer did not pay'),
          ),
          RadioListTile<String>(
            value: 'Customer did not accept the order',
            groupValue: selectedReason.value,
            onChanged: (value) {
              selectedReason.value = value;
            },
            title: Text('Customer did not accept the order'),
          ),
          RadioListTile<String>(
            value: 'Other',
            groupValue: selectedReason.value,
            onChanged: (value) {
              selectedReason.value = value;
            },
            title: Text('Other'),
          ),
          if (selectedReason.value == 'Other') ...[
            SizedBox(height: 8),
            TextField(
              controller: otherReasonController,
              decoration: InputDecoration(
                hintText: 'Enter other reason',
                border: OutlineInputBorder(),
              ),
            ),
          ],
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () async {
                final reason = selectedReason.value == 'Other'
                    ? otherReasonController.text
                    : selectedReason.value;

                if (reason != null) {
                  try {
                    await notifier.write(
                      subscriptionCustomer,
                      true,
                      reason,
                    );
                  } catch (e) {
                    context.error(e);
                  }
                  await ref.refresh(getSubscriptionCustomerDetailsProvider(
                    deliveryRouteId: deliveryRouteId,
                    scheduleId: scheduleId ?? "",
                  ));
                  await ref.refresh(
                    getProductProvider(
                        scheduleId: ref.read(selectedScheduleIdProvider) ?? "",
                        date: DateTime.now()),
                  );
                  ref.refresh(getProductProvider(
                      scheduleId: scheduleId ?? '',
                      date: ref.read(dateTimeRangeProvider).start));
                  ref.refresh(subscriptionScheduleProvider);
                  context.push('/deliveryScreen', extra: deliveryRouteId);
                }
              },
              child: LoadingButtonTextWrapper(
                  loading: state.loading, child: Text('Update')),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.black,
                textStyle: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
