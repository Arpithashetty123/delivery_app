// ignore_for_file: non_constant_identifier_names

import 'package:delivery/core/models/live_order_data.dart';
import 'package:delivery/core/models/location.dart';
import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/order_group_metadata.dart';
import 'package:delivery/core/models/order_group_params.dart';
import 'package:delivery/core/models/order_group_update_data.dart';
import 'package:delivery/core/models/order_summary.dart';
import 'package:delivery/core/models/otp_response.dart';
import 'package:delivery/core/models/payment_methods_response.dart';
import 'package:delivery/core/models/complete_order_request.dart';
import 'package:delivery/core/models/complete_order_response.dart';
import 'package:delivery/core/providers/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:retrofit/retrofit.dart';

// final authRepositoryProvider = Provider(AuthRepository.new);

// class AuthRepository {
//   final Ref _ref;

//   AuthRepository(this._ref);

// }

part 'order_repository.g.dart';

final orderRepositoryProvider =
    Provider((ref) => OrderRepository(ref.read(dioProvider)));

@RestApi()
abstract class OrderRepository {
  factory OrderRepository(Dio dio) = _OrderRepository;

  @GET('/delivery/orders/instant-statistics')
  Future<OrderSummary> getSummary({
    @Header('Store-Id') required String storeId,
    // @Query('uid') String uid,
    @Query('from') required String from,
    @Query('to') required String to,
  });

  @GET('/delivery/orders')
  Future<List<OrderGroupMetadata>> listOrders({
    @Header('Store-Id') required String storeId,
    @Query('from') required String from,
    @Query('to') required String to,
    @Query('status') required String status,
  });

  @POST('/delivery/orders')
  Future<OrderGroup> getOrderGroup({
    @Header('Store-Id') required String storeId,
    @Body() required OrderGroupParams body,
  });

  @PUT('/delivery/orders')
  Future<void> updateOrderGroup(
    @Header('Store-Id') String storeId,
    @Body() OrderGroupUpdateData params,
  );

   @POST('/tracking/initiate')
  Future<void> initiateTracking(
    @Body() OrderLocation params,
  );

     @GET('/tracking/initial')
  Future<LiveOrderData> initialTracking(
  );

    @POST('/tracking/update-tracking')
  Future<void> updateTracking(
    @Body() OrderLocation params,
  );
    @POST('/tracking/cancel-tracking')
  Future<void> cancelTracking(
    @Body() OrderLocation params,
  );
    @POST('/tracking/complete-tracking')
  Future<void> completeTracking(
    @Body() OrderLocation params,
  );


    @POST('/customers/auth/send-delivery-otp')
  Future<OtpResponse> sendDeliveryOtp({
    @Field() String? customerId,
  });



    @POST('/customers/auth/verify-delivery-otp')
  Future<HttpResponse> verifyDeliveryOtp(
  @Body() VerifyDeliveryOtp params,
  );

  @GET('/v2/delivery/orders/payment-methods')
  Future<PaymentMethodsResponse> getPaymentMethods({
    @Query('storeId') required String storeId,
    @Query('customerId') required String customerId,
    @Query('orderId') required String orderId,
    @Query('retry') bool? retry,
  });

  @PATCH('/v2/delivery/orders/complete')
  Future<CompleteOrderResponse> completeOrder({
    @Body() required CompleteOrderRequest body,
  });


}
