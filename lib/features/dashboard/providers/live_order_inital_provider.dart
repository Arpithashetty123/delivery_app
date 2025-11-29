import 'package:delivery/core/models/live_order_data.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'live_order_inital_provider.g.dart';

@riverpod
FutureOr<LiveOrderData> liveOrderInitail(LiveOrderInitailRef ref, ) {
  return ref.read(orderRepositoryProvider).initialTracking();
}
