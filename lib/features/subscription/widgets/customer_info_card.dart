import 'package:delivery/core/models/subscription_customer_address.dart';
import 'package:delivery/features/components/outlined_card.dart';
import 'package:delivery/features/components/svg_icon.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

class CustomerInfoCard extends StatelessWidget {
  final SubscriptionCustomerAddress address;

  const CustomerInfoCard({super.key, required this.address});
  @override
  Widget build(BuildContext context) {
    final labels = context.labels;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: OutlinedCard(
        outlineColor: context.scheme.outlineVariant.withOpacity(0.5),
        margin: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.formated,
                    style: context.style.titleSmall,
                  ),
                
                ],
              ),
            ),
            Divider(
              height: 0,
              color: context.scheme.outlineVariant.withOpacity(0.5),
            ),
            Row(
              children: [
                if (address.lat != null)
                  Expanded(
                    child: TextButton.icon(
                      icon: SvgIcon(
                        IconAssets.locationPin,
                        color: context.scheme.secondary,
                        size: 20,
                      ),
                      onPressed: () {
                        context.launchMapRoute(
                          double.parse(address.lat ?? '0'),
                          double.parse(address.lng ?? '0'),
                        );
                        print('${address.lat} ${address.lng}');
                      },
                      label: Text(
                        labels.showDirection,
                        style: context.style.titleSmall,
                      ),
                    ),
                  ),
                Container(
                  width: 1,
                  height: 32,
                  color: context.scheme.outlineVariant.withOpacity(0.5),
                ),
                Expanded(
                  child: TextButton.icon(
                    icon: SvgIcon(
                      IconAssets.callRing,
                      color: context.scheme.secondary,
                      size: 20,
                    ),
                    onPressed: () async {
                      final value = await launchUrlString(
                        'tel:${address.mobile}',
                      );
                    },
                    label: Text(
                      labels.contactCustomer,
                      style: context.style.titleSmall,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
