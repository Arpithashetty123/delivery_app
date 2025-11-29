// ignore_for_file: avoid_unnecessary_containers, prefer_const_declarations

import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:delivery/core/models/order.dart';
import 'package:delivery/core/models/order_item.dart';
import 'package:delivery/features/orders/providers/complete_notifier_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';


class ItemInfoTile extends StatelessWidget {
  const ItemInfoTile({
    super.key,
    required this.product,
    this.qt,
    this.expanded,
  });

  final OrderItem product;
  final num? qt;
  final bool? expanded;
  @override
  Widget build(BuildContext context) {
    final labels = context.labels;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: AspectRatio(
        aspectRatio: 1,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            border: Border.all(
              color: context.scheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(4),
            image: DecorationImage(
              image: CachedNetworkImageProvider(
                product.image,
              ),
            ),
          ),
        ),
      ),
      title: Text(
        product.name,
        style: context.style.bodyMedium,
      ),
      subtitle: product.label != null? Text(product.label!): null,
      trailing: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Qty: ${qt != null ? "$qt/" : ""}${product.quantity}",
            style: context.style.titleSmall!,
          ),
          // if (expanded != null && !expanded!)
          //   Row(
          //     mainAxisSize: MainAxisSize.min,
          //     children: [
          //       Text(
          //         "Edit",
          //       ),
          //       Icon(
          //         Icons.keyboard_arrow_down,
          //       ),
          //     ],
          //   ),
        ],
      ),
    );
  }
}

class ItemTile extends HookConsumerWidget {
  const ItemTile({
    super.key,
    required this.product,
    required this.order,
    required this.provider,
  });

  final Order order;
  final OrderItem product;
  final CompleteOrderNotifierProvider provider;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;

    final state = ref.read(provider);
    // final notifier = ref.read(provider.notifier);

    // final orderDelivery = state.data.deliveryData!
    //     .firstWhere((element) => element.orderId == order.id);

    // final delivery = state.data.deliveryData!
    //     .firstWhere((element) => element.orderId == order.id)
    //     .deliveryItemsData
    //     .firstWhere((element) => element.orderDetailId == product.id);

    // final expanded = state.selectedItemId == product.id;
    final expanded = false;

    // void toggle() {
    //   notifier.toggleItemSelection(expanded ? null : product.id);
    // }

    final expandable = false;
    // final expandable = order.orderStatus == OrderStatus.Out_For_Delivery &&
    //     orderDelivery.cancel == null &&
    //     orderDelivery.reportIssue == null;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.scheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              // onTap: expandable
              //     ? () {
              //         toggle();
              //       }
              //     : null,
              child: Container(
                child: ItemInfoTile(
                  product: product,
                  qt: product.quantity,
                  expanded: expandable
                      ? expanded
                      : null,
                ),
              ),
            ),
            // if (expanded) ...[
            //   if (delivery.cancel == null && delivery.reportIssue == null)
            //     UpdaterWidget<PartialDeliveryReason>(
            //       reasonTitle: labels.reasonForPartialDelivery,
            //       label: labels.totalQty,
            //       value: delivery.quantityOrdered,
            //       newLabel: labels.deliveryQty,
            //       newValue: delivery.quantityDelivered,
            //       commentChanged: delivery.partialDelivery?.reason ==
            //               PartialDeliveryReason.other
            //           ? (value) {
            //               notifier.deliveryItemsDataChanged(
            //                 order.id,
            //                 delivery.copyWith(
            //                   partialDelivery:
            //                       delivery.partialDelivery?.copyWith(
            //                     comment: value,
            //                   ),
            //                 ),
            //               );
            //             }
            //           : null,
            //       comment: delivery.partialDelivery?.comment,
            //       reasons:
            //           delivery.quantityOrdered != delivery.quantityDelivered
            //               ? PartialDeliveryReason.values.map((e) => e).toList()
            //               : null,
            //       newValueChanged: (value) {
            //         if (value != null) {
            //           final updated = delivery.copyWith(
            //             quantityDelivered: value.toDouble(),
            //             clearPartialDelivery: value == delivery.quantityOrdered,
            //             partialDelivery: value != delivery.quantityOrdered
            //                 ? QuantityReasonComment(
            //                     quantity:
            //                         delivery.quantityOrdered - value.toDouble(),
            //                     reason: delivery.partialDelivery?.reason ??
            //                         PartialDeliveryReason.damaged,
            //                     comment: delivery.partialDelivery?.comment)
            //                 : null,
            //           );
            //           notifier.deliveryItemsDataChanged(order.id, updated);
            //         }
            //       },
            //       reasonLabel: (t) => labels.labelByPartialDeliveryReason(t),
            //       selectedReason: delivery.partialDelivery?.reason
            //           as PartialDeliveryReason?,
            //       reasonChanged: (value) {
            //         notifier.deliveryItemsDataChanged(
            //           order.id,
            //           delivery.copyWith(
            //             partialDelivery: delivery.partialDelivery?.copyWith(
            //               reason: value,
            //               clearComment: value != PartialDeliveryReason.other,
            //             ),
            //           ),
            //         );
            //       },
            //     ),
            //   const SizedBox(height: 16),
            //   delivery.cancel == null && delivery.reportIssue == null
            //       ? Row(
            //           children: [
            //             Expanded(
            //               child: TextButton(
            //                 onPressed: () {
            //                   notifier.deliveryItemsDataChanged(
            //                     order.id,
            //                     delivery.copyWith(
            //                       cancel: ReasonComment(
            //                         reason: CancelReason.rejected,
            //                       ),
            //                       clearPartialDelivery: true,
            //                       quantityDelivered: 0,
            //                     ),
            //                     true,
            //                   );
            //                 },
            //                 child: const Text("Cancel"),
            //               ),
            //             ),
            //             Expanded(
            //               child: TextButton(
            //                 onPressed: () {
            //                   notifier.deliveryItemsDataChanged(
            //                     order.id,
            //                     delivery.copyWith(
            //                       reportIssue: ReasonComment(
            //                         reason: ReportAnIssue.damaged,
            //                       ),
            //                       clearPartialDelivery: true,
            //                       quantityDelivered: 0,
            //                     ),
            //                     true,
            //                   );
            //                 },
            //                 child: const Text("Report Issue"),
            //               ),
            //             ),
            //           ],
            //         )
            //       :
            //        delivery.cancel != null
            //           ? OutlinedCard(
            //               margin: EdgeInsets.zero,
            //               child: Column(
            //                 crossAxisAlignment: CrossAxisAlignment.stretch,
            //                 children: [
            //                   Row(
            //                     mainAxisAlignment:
            //                         MainAxisAlignment.spaceBetween,
            //                     children: [
            //                       const Padding(
            //                         padding:
            //                             EdgeInsets.symmetric(horizontal: 16),
            //                         child: Text(
            //                           'Cancel Reason',
            //                         ),
            //                       ),
            //                       IconButton(
            //                         onPressed: () {
            //                           notifier.deliveryItemsDataChanged(
            //                             order.id,
            //                             delivery.copyWith(
            //                               clearCancel: true,
            //                               quantityDelivered:
            //                                   delivery.quantityOrdered,
            //                             ),
            //                           );
            //                         },
            //                         icon: const Icon(
            //                           Icons.clear_rounded,
            //                         ),
            //                       ),
            //                     ],
            //                   ),
            //                   UpdaterWidget<CancelReason>(
            //                     reasons: CancelReason.values,
            //                     reasonLabel: (t) =>
            //                         labels.labelByCancelReason(t),
            //                     comment: delivery.cancel?.comment,
            //                     commentChanged: delivery.cancel?.reason ==
            //                             CancelReason.other
            //                         ? (value) {
            //                             notifier.deliveryItemsDataChanged(
            //                               order.id,
            //                               delivery.copyWith(
            //                                   cancel: delivery.cancel?.copyWith(
            //                                 comment: value,
            //                               )),
            //                             );
            //                           }
            //                         : null,
            //                     selectedReason:
            //                         delivery.cancel?.reason as CancelReason?,
            //                     reasonChanged: (value) {
            //                       notifier.deliveryItemsDataChanged(
            //                         order.id,
            //                         delivery.copyWith(
            //                           cancel: delivery.cancel?.copyWith(
            //                             reason: value,
            //                             clearComment:
            //                                 value != CancelReason.other,
            //                           ),
            //                         ),
            //                       );
            //                     },
            //                   ),
            //                 ],
            //               ),
            //             )
            //          : 
            //           OutlinedCard(
            //               margin: EdgeInsets.zero,
            //               child: Column(
            //                 crossAxisAlignment: CrossAxisAlignment.stretch,
            //                 children: [
            //                   Row(
            //                     mainAxisAlignment:
            //                         MainAxisAlignment.spaceBetween,
            //                     children: [
            //                       const Padding(
            //                         padding:
            //                             EdgeInsets.symmetric(horizontal: 16),
            //                         child: Text(
            //                           'Report Issue',
            //                         ),
            //                       ),
            //                       IconButton(
            //                         onPressed: () {
            //                           notifier.deliveryItemsDataChanged(
            //                             order.id,
            //                             delivery.copyWith(
            //                               clearReportIssue: true,
            //                               quantityDelivered:
            //                                   delivery.quantityOrdered,
            //                             ),
            //                           );
            //                         },
            //                         icon: const Icon(
            //                           Icons.clear_rounded,
            //                         ),
            //                       ),
            //                     ],
            //                   ),
            //                   UpdaterWidget<ReportAnIssue>(
            //                     reasons: const [
            //                       ReportAnIssue.damaged,
            //                       ReportAnIssue.other,
            //                     ],
            //                     reasonLabel: (t) =>
            //                         labels.labelByReportAnIssue(t),
            //                     comment: delivery.reportIssue?.comment,
            //                     commentChanged: delivery.reportIssue?.reason ==
            //                             ReportAnIssue.other
            //                         ? (value) {
            //                             notifier.deliveryItemsDataChanged(
            //                               order.id,
            //                               delivery.copyWith(
            //                                 reportIssue:
            //                                     delivery.reportIssue?.copyWith(
            //                                   comment: value,
            //                                 ),
            //                               ),
            //                             );
            //                           }
            //                         : null,
            //                     selectedReason: delivery.reportIssue?.reason
            //                         as ReportAnIssue?,
            //                     reasonChanged: (value) {
            //                       notifier.deliveryItemsDataChanged(
            //                         order.id,
            //                         delivery.copyWith(
            //                           reportIssue:
            //                               delivery.reportIssue?.copyWith(
            //                             reason: value,
            //                             clearComment:
            //                                 value != ReportAnIssue.other,
            //                           ),
            //                         ),
            //                       );
            //                     },
            //                   ),
            //                 ],
            //               ),
            //             ),
            //   const SizedBox(height: 8),
            // ] else ...[
            //   if (delivery.reportIssue != null) ...[
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Text(
            //           'Report Issue:',
            //           style: TextStyle(
            //             color: context.scheme.outline,
            //           ),
            //         ),
            //         Flexible(
            //           child: Text(
            //             delivery.reportIssue!.comment ??
            //                 labels.labelByReportAnIssue(
            //                   delivery.reportIssue!.reason as ReportAnIssue,
            //                 ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ],
            //   if (delivery.cancel != null) ...[
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Text(
            //           'Cancel:',
            //           style: TextStyle(
            //             color: context.scheme.outline,
            //           ),
            //         ),
            //         Flexible(
            //           child: Text(
            //             delivery.cancel!.comment ??
            //                 labels.labelByCancelReason(
            //                   delivery.cancel!.reason as CancelReason,
            //                 ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ],
            //   if (delivery.cancel != null || delivery.reportIssue != null)
            //     const SizedBox(height: 8),
            // ],
          ],
        ),
      ),
    );

    // return Container(
    //   decoration: BoxDecoration(
    //       border: Border.all(
    //         color: context.scheme.outlineVariant,
    //       ),
    //       borderRadius: BorderRadius.circular(4)),
    //   child: expanded
    //       ? OutlinedCard(
    //           margin: const EdgeInsets.symmetric(vertical: 8),
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               const SizedBox(height: 4),
    //               InkWell(
    //                 onTap: () {
    //                   toggle();
    //                 },
    //                 child: Padding(
    //                   padding: const EdgeInsets.symmetric(horizontal: 12),
    //                   child: ItemInfoTile(
    //                     product: product,
    //                     qt: delivery.quantityDelivered,
    //                   ),
    //                 ),
    //               ),
    //               UpdaterWidget<PartialDeliveryReason>(
    //                 reasonTitle: labels.reasonForPartialDelivery,
    //                 label: labels.totalQty,
    //                 value: delivery.quantityOrdered,
    //                 newLabel: labels.deliveryQty,
    //                 newValue: delivery.quantityDelivered,
    //                 commentChanged: delivery.partialDelivery?.reason ==
    //                         PartialDeliveryReason.other
    //                     ? (value) {
    //                         notifier.deliveryItemsDataChanged(
    //                           order.id,
    //                           delivery.copyWith(
    //                             partialDelivery:
    //                                 delivery.partialDelivery?.copyWith(
    //                               comment: value,
    //                             ),
    //                           ),
    //                         );
    //                       }
    //                     : null,
    //                 comment: delivery.partialDelivery?.comment,
    //                 reasons: delivery.quantityOrdered !=
    //                         delivery.quantityDelivered
    //                     ? PartialDeliveryReason.values.map((e) => e).toList()
    //                     : null,
    //                 newValueChanged: (value) {
    //                   if (value != null) {
    //                     final updated = delivery.copyWith(
    //                       quantityDelivered: value.toDouble(),
    //                       clearPartialDelivery:
    //                           value == delivery.quantityOrdered,
    //                       partialDelivery: value != delivery.quantityOrdered
    //                           ? QuantityReasonComment(
    //                               quantity: delivery.quantityOrdered -
    //                                   value.toDouble(),
    //                               reason: delivery.partialDelivery?.reason ??
    //                                   PartialDeliveryReason.damaged,
    //                               comment: delivery.partialDelivery?.comment)
    //                           : null,
    //                     );
    //                     notifier.deliveryItemsDataChanged(order.id, updated);
    //                   }
    //                 },
    //                 reasonLabel: (t) => labels.labelByPartialDeliveryReason(t),
    //                 selectedReason: delivery.partialDelivery?.reason
    //                     as PartialDeliveryReason?,
    //                 reasonChanged: (value) {
    //                   notifier.deliveryItemsDataChanged(
    //                     order.id,
    //                     delivery.copyWith(
    //                       partialDelivery: delivery.partialDelivery?.copyWith(
    //                         reason: value,
    //                         clearComment: value != PartialDeliveryReason.other,
    //                       ),
    //                     ),
    //                   );
    //                 },
    //               ),
    //               const SizedBox(height: 16),
    //             ],
    //           ),
    //         )
    //       : InkWell(
    //           onTap: expandable && delivery.cancel == null
    //               ? () {
    //                   toggle();
    //                 }
    //               : null,
    //           child: Row(
    //             children: [
    //               Expanded(
    //                 child: ItemInfoTile(
    //                   product: product,
    //                   qt: delivery.quantityDelivered,
    //                 ),
    //               ),
    //               if (expandable && delivery.cancel == null)
    //                 const Padding(
    //                   padding: EdgeInsets.only(left: 8),
    //                   child: Icon(
    //                     Icons.mode_edit_outline_rounded,
    //                     size: 20,
    //                   ),
    //                 ),
    //             ],
    //           ),
    //         ),
    // );
  }
}
