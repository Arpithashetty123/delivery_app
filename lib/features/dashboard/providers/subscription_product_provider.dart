// import 'package:delivery/core/models/subscription_data.dart';
// import 'package:delivery/core/repositories/subscription_repository.dart';
// import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'subscription_product_provider.g.dart';

// @riverpod
// FutureOr<List<SubscriptionData>> getCustomerData(
//   GetCustomerDataRef ref, {
//   DateTime? date,
//   required String scheduleId,
//   required String deliveryRouteId,
// }) async {
//   final res =
//       await ref.read(subscriptionRepositoryProvider).getSubscriptionCustomer(
//             storeId: ref.read(selectedProvider)!.storeId,
//             scheduleId: scheduleId,
//             deliveryRouteId: deliveryRouteId,
//           );
//   return (res.data as Iterable)
//       .map((e) => SubscriptionData.fromJson(e))
//       .toList();
// }
