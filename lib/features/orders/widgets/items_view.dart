import 'package:delivery/core/models/order.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/complete_notifier_provider.dart';
import 'item_tile.dart';

class ItemsView extends ConsumerWidget {
  const ItemsView({super.key, required this.e, required this.provider});
  final Order e;
  final CompleteOrderNotifierProvider provider;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(labels.itemList),
        const SizedBox(height: 8),
        ...e.items.map(
          (p) => ItemTile(
            product: p,
            order: e,
            provider: provider,
          ),
        ),
      ],
    );
  }
}
