import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/order_group_params.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_group_provider.g.dart';

@riverpod
FutureOr<OrderGroup> orderGroup(OrderGroupRef ref, OrderGroupParams params) {
  return ref.read(orderRepositoryProvider).getOrderGroup(
        body: params,
        storeId: ref.read(selectedProvider)!.storeId,
      );
}
