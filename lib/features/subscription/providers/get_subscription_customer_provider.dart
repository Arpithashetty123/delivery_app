import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_subscription_customer_provider.g.dart';

@riverpod
FutureOr<List<SubscriptionCustomerData>> getSubscriptionCustomerDetails(
  GetSubscriptionCustomerDetailsRef ref, {
  required String deliveryRouteId,
  required String scheduleId,
}) async {
  final res =
      await ref.read(subscriptionRepositoryProvider).getSubscriptionCustomer(
            storeId: ref.read(selectedProvider)!.storeId,
            scheduleId: scheduleId,
            deliveryRouteId: deliveryRouteId,
          );
  return res;
}
