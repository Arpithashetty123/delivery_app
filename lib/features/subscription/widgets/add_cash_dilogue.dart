import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';

class AddCashDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isSmallScreen = constraints.maxWidth < 400;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Add cash',
                  style: context.style.titleMedium,
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Enter Amount',
                    prefixIcon: Icon(Icons.currency_rupee),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 20),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: isSmallScreen
                      ? WrapAlignment.center
                      : WrapAlignment.spaceBetween,
                  children: [
                    AmountButton(amount: 5000),
                    AmountButton(amount: 10000),
                    AmountButton(amount: 15000),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {},
                    child: Text(
                      'Proceed',
                      style: context.style.bodyMedium!
                          .copyWith(color: context.scheme.onPrimary),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class AmountButton extends StatelessWidget {
  final int amount;

  AmountButton({required this.amount});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.3,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: context.scheme.primaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        onPressed: () {},
        child: Text(
          '₹ $amount',
          style: context.style.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
