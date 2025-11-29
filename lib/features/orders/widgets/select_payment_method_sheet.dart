import 'package:delivery/core/enums/payment_type.dart';
import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SelectPaymentMethodSheet extends HookConsumerWidget {
  const SelectPaymentMethodSheet({super.key, required this.data});

  final OrderGroup data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentType = useState<PaymentType?>(null);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: context.scheme.outlineVariant),
                borderRadius: BorderRadius.circular(8),
                color: paymentType.value == PaymentType.wallet? context.scheme.background : null,
              ),
              child: RadioListTile(
                value: PaymentType.wallet,
                groupValue: paymentType.value,
                onChanged: (v) {
                  paymentType.value = v as PaymentType;
                },
                title: Text('Wallet'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (data.walletBalance?.crim != null)
                      Text(
                        'Available Balance ${data.walletBalance!.asRupee(ref)}',
                        style: context.style.bodySmall?.copyWith(
                          color: context.scheme.secondary,
                        ),
                      ),
                    if (data.creditWalletBalance?.crim != null)
                      Text(
                        'Credit Wallet balance ${data.creditWalletBalance!.asRupee(ref)}',
                        style: context.style.bodySmall?.copyWith(
                          color: context.scheme.error,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: context.scheme.outlineVariant),
                borderRadius: BorderRadius.circular(8),
              ),
              child: RadioListTile(
                value: PaymentType.cashOnDelivery,
                groupValue: paymentType.value,
                onChanged: (v) {
                  paymentType.value = v as PaymentType;
                },
                title: Text('Cash'),
              ),
            ),
            SizedBox(height: 16),
            FilledButton(
              onPressed: paymentType.value != null
                  ? () {
                      Navigator.pop(context, paymentType.value);
                    }
                  : null,
              child: const Text('Complete Order'),
            ),
          ],
        ),
      ),
    );
  }
}
