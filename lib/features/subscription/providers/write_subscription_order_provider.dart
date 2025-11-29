import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/core/extensions.dart';
import 'package:delivery/core/models/subscription_customer_data.dart';
import 'package:delivery/core/models/subscription_order_data.dart';
import 'package:delivery/core/models/subscription_order_metadata.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/subscription/models/write_subscription_order_state.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'write_subscription_order_provider.g.dart';

@riverpod
class WriteSubscriptionOrderProvider extends _$WriteSubscriptionOrderProvider {
  @override
  WriteSubscriptionOrderState build(
      [SubscriptionOrderData? subscriptionOrderData]) {
    return WriteSubscriptionOrderState(
      subscriptionOrderData: subscriptionOrderData ??
          SubscriptionOrderData(
            customerId: '',
            subscription: false,
            orders: [
              SubscriptionOrderMetadata(
                  id: '',
                  deliveryId: '',
                  status: '',
                  partialDelivery: false,
                  deliveredQuantity: 0,
                  reason: '')
            ],
          ),
    );
  }

  void deliveredQuantityChanged(
    SubscriptionCustomerData subscriptionCustomer,
    int index,
    int quantity,
  ) {
    if (state.orders.isEmpty) {
      state = state.copyWith(
        orders: List<SubscriptionOrderMetadata>.from(
          subscriptionCustomer.orders.map((order) => SubscriptionOrderMetadata(
                id: order.orderId,
                deliveryId: null,
                status: DeliveryStatus.delivered.name,
                partialDelivery: false,
                deliveredQuantity: order.productQuantity,
                reason: null,
              )),
        ),
      );
    }

    var updatedOrders = List<SubscriptionOrderMetadata>.from(state.orders);

    if (index >= 0 && index < updatedOrders.length) {
      updatedOrders[index] = updatedOrders[index].copyWith(
        deliveredQuantity: quantity,
        partialDelivery: true,
        reason: null,
      );
    } else {
      print("Index out of bounds: $index");
      return;
    }

    state = state.copyWith(
      orders: updatedOrders,
    );
    state = state.copyWith(
      ordersTobeSend: updatedOrders,
    );
  }

  void reasonChanged(
    // SubscriptionCustomerData subscriptionCustomer,
    int index,
    String reason,
  ) {
    if (state.orders.isEmpty) {
      state = state.copyWith(
        orders: List<SubscriptionOrderMetadata>.from(
          state.ordersTobeSend.map((order) => SubscriptionOrderMetadata(
                id: order.id,
                deliveryId: null,
                status: DeliveryStatus.delivered.name,
                partialDelivery: false,
                deliveredQuantity: order.deliveredQuantity,
                reason: null,
              )),
        ),
      );
    }

    var updatedOrders = List<SubscriptionOrderMetadata>.from(state.orders);

    if (index >= 0 && index < updatedOrders.length) {
      updatedOrders[index] = updatedOrders[index].copyWith(
        // deliveredQuantity: quantity,
        // partialDelivery: true,
        reason: reason,
      );
    } else {
      print("Index out of bounds: $index");
      return;
    }

    state = state.copyWith(
      orders: updatedOrders,
    );
    state = state.copyWith(
      ordersTobeSend: updatedOrders,
    );
  }

  void userIdChanged(String v) {
    state = state.copyWith(
      subscriptionOrderData: state.subscriptionOrderData.copyWith(
        customerId: v,
      ),
    );
  }

  void subscriptionChanged(bool v) {
    state = state.copyWith(
      subscriptionOrderData: state.subscriptionOrderData.copyWith(
        subscription: v,
      ),
    );
  }

  void ordersChanged() {
    state = state.copyWith(
      subscriptionOrderData: state.subscriptionOrderData.copyWith(
        orders: state.subscriptionOrderData.orders,
      ),
    );
  }

  SubscriptionRepository get _repository =>
      ref.read(subscriptionRepositoryProvider);

  Future<void> write(SubscriptionCustomerData subscriptionCustomer,
      bool isCancelld, String reason) async {
    try {
      state = state.copyWith(loading: true);

      var updated = SubscriptionOrderData(
        customerId: subscriptionCustomer.customerAddress.customerId,
        subscription: true,
        orders: subscriptionCustomer.orders
            .map(
              (element) => SubscriptionOrderMetadata(
                // partial delivery conditions
                id: element.orderId,
                deliveryId: null,
                status: isCancelld == true
                    ? DeliveryStatus.cancelled.name
                    : DeliveryStatus.delivered.name,
                partialDelivery: false, //true
                // deliveredQuantity: element.productQuantity,//it partial delivery it should be sent
                deliveredQuantity: null,
                reason:
                    isCancelld == true ? reason : null, //reason should be there
              ),
            )
            .toList(),
      );

      await _repository.CompleteOrder(
          ref.read(selectedProvider)!.storeId, updated);
      state = state.copyWith(loading: false);
      // ref.refresh(rolesNotifierProvider.notifier).refresh();
    } on DioException catch (e) {
      state = state.copyWith(loading: false);
      return Future.error(e.parse);
    }
  }

  Future<void> writePartilDelivery(
    SubscriptionCustomerData subscriptionCustomer,
  ) async {
    try {
      state = state.copyWith(loading: true);
      var updated = SubscriptionOrderData(
        customerId: subscriptionCustomer.customerAddress.customerId,
        subscription: true,
        orders: state.ordersTobeSend,
      );

      await _repository.CompleteOrder(
          ref.read(selectedProvider)!.storeId, updated);

      state = state.copyWith(loading: false);
    } on DioException catch (e) {
      state = state.copyWith(loading: false);
      return Future.error(e.parse);
    }
  }
}
