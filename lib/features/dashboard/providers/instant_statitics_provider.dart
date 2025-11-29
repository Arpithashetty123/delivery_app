import 'package:delivery/core/models/order_summary.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'instant_statitics_provider.g.dart';

@riverpod
Future<OrderSummary> instantStatitics(
  InstantStatiticsRef ref,
  DateTime fromDate,
  DateTime toDate,
) async {
  ref.keepAlive();
  ref.watch(sessionProvider.select((value) => value?.user.id));
  return ref.read(orderRepositoryProvider).getSummary(
        from: fromDate.toUtc().toIso8601String(),
        to: toDate
            .add(const Duration(hours: 23, minutes: 59, seconds: 59))
            .toUtc()
            .toIso8601String(),
        // storeId: "65e57a2682116a4b180fa76b",
        storeId: ref.read(selectedProvider)!.storeId,
      );
}
