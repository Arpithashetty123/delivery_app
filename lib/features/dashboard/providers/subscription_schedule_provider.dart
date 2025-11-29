import 'package:delivery/core/models/subscription_schedule.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'subscription_schedule_provider.g.dart';

@riverpod
Future<List<SubscriptionSchedule>> subscriptionSchedule(
  SubscriptionScheduleRef ref,
) {
  return ref.read(subscriptionRepositoryProvider).getSchedule(
        storeId: ref.read(selectedProvider)!.storeId,
      );
}
