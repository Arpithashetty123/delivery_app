import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/core/models/order_group_metadata.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_group_metadatas_provider.g.dart';

@riverpod
Future<List<OrderGroupMetadata>> orderGroupMetadatas(OrderGroupMetadatasRef ref,
    DeliveryStatus status, DateTime fromDate, DateTime toDate) {
  return ref.read(orderRepositoryProvider).listOrders(
        storeId: ref.read(selectedProvider)!.storeId,
        from: fromDate.toUtc().toIso8601String(),
        to: toDate
            .add(const Duration(hours: 23, minutes: 59, seconds: 59))
            .toUtc()
            .toIso8601String(),
        status: status.name,
      );
}
