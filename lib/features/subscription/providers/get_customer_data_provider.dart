import 'package:delivery/core/models/subscription_product_data.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_customer_data_provider.g.dart';

@riverpod
FutureOr<List<SubscriptionProductData>> getProduct(
  GetProductRef ref, {
  required String scheduleId,
  required DateTime date,
}) async {
  final res = await ref.read(subscriptionRepositoryProvider).getUniqueProduct(
        storeId: ref.read(selectedProvider)!.storeId,
        date: date,
        scheduleId: scheduleId,
      );
  return res;
}
