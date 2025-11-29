// ignore_for_file: non_constant_identifier_names

import 'package:delivery/core/models/pickup_responce.dart';
import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/core/models/subscription_order_data.dart';
import 'package:delivery/core/models/subscription_product_data.dart';
import 'package:delivery/core/models/subscription_schedule.dart';
import 'package:delivery/core/providers/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:retrofit/retrofit.dart';

// final authRepositoryProvider = Provider(AuthRepository.new);
// class AuthRepository {
//   final Ref _ref;
//   AuthRepository(this._ref);
// }

part 'subscription_repository.g.dart';

final subscriptionRepositoryProvider =
    Provider((ref) => SubscriptionRepository(ref.read(dioProvider)));

@RestApi()
abstract class SubscriptionRepository {
  factory SubscriptionRepository(Dio dio) = _SubscriptionRepository;

  @GET('/delivery/orders/subscription-schedules')
  Future<List<SubscriptionSchedule>> getSchedule({
    @Header('Store-Id') required String storeId,
    // @Query('uid') String uid,
  });
  @GET('/delivery/orders/subscription-statistics')
  Future<List<SubscriptionProductData>> getUniqueProduct({
    @Header('Store-Id') required String storeId,
    @Query('date') required DateTime date,
    @Query('scheduleId') required String scheduleId,
  });
  @PUT('/delivery/orders/confirm-pickup')
  Future<List<PickupResponceData>> listByIds(
    @Header('Store-Id') String storeId,
    @Field('orderIds') List<String> ids,
  );
  @PUT('/delivery/orders')
  Future<HttpResponse> CompleteOrder(
    @Header('Store-Id') String storeId,
    @Body() SubscriptionOrderData subscriptionOrderData,
  );
  @GET('/delivery/orders/subscription-customers')
  Future<List<SubscriptionCustomerData>> getSubscriptionCustomer({
    @Header('Store-Id') required String storeId,
    @Query('deliveryRouteId') required String deliveryRouteId,
    @Query('scheduleId') required String scheduleId,
  });
  @PATCH('/delivery/orders/update-delivery-priority')
  Future<HttpResponse> updateIndex(
    @Header('Store-Id') String storeId,
    @Field('addressId') String addressId,
    @Field('newIndex') int newIndex,
  );
}
