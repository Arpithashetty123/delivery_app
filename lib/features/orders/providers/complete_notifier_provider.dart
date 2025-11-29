// ignore_for_file: unused_result

import 'package:delivery/core/enums/delivery_status.dart';
import 'package:delivery/core/enums/payment_type.dart';
import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/order_group_update_data.dart';
import 'package:delivery/core/models/order_update_data.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/orders/models/complete_order_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'complete_notifier_provider.g.dart';

@riverpod
class CompleteOrderNotifier extends _$CompleteOrderNotifier {
  @override
  CompleteOrderState build(OrderGroup order) {
    return CompleteOrderState(
      data: OrderGroupUpdateData(
        customerId: order.customer.id,
        orders: order.orders
            .map(
              (e) => OrderUpdateData(
                id: e.id,
                deliveryId: e.deliveryId,
                status: e.status,
                
              ),
            )
            .toList(),
      ),
    );
  }

  OrderRepository get _repository => ref.read(orderRepositoryProvider);

  String get _storeId => ref.read(selectedProvider)!.storeId;

  void reasonChanged(String orderId, String? reason) {
    state = state.copyWith(
      data: state.data.copyWith(
        orders: state.data.orders
            .map(
              (e) => e.id == orderId ? e.copyWith(reason: reason) : e,
            )
            .toList(),
      ),
    );
  }

  void statusChanged(String orderId, DeliveryStatus status) {
    state = state.copyWith(
      data: state.data.copyWith(
        orders: state.data.orders
            .map(
              (e) => e.id == orderId ? e.copyWith(status: status) : e,
            )
            .toList(),
      ),
    );
  }

  Future<void> reschedule() async {
    try {
      state = state.copyWith(
        loading: true,
      );
      await _repository.updateOrderGroup(
        _storeId,
        state.data.copyWith(
          orders: state.data.orders
              .map(
                (e) => e.copyWith(
                  status: DeliveryStatus.rescheduled,
                ),
              )
              .toList(),
        ),
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
      );
      return Future.error(e);
    }
  }

  Future<void> completeOrder(PaymentType? type) async {
    try {
      state = state.copyWith(
        loading: true,
      );
      await _repository.updateOrderGroup(
        _storeId,
        state.data.copyWith(
            orders: state.data.orders
                .map(
                  (e) => e.copyWith(
                    status: DeliveryStatus.delivered,
                    reason: null,
                  ),
                )
                .toList(),
            cashCollected: type == PaymentType.cashOnDelivery ||
                type == PaymentType.walletAndCashOnDelivery,
            walletUsed: type == PaymentType.wallet),
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
      );
      return Future.error(e);
    }
  }

  Future<void> reportAnIssue() async {
    try {
      state = state.copyWith(
        loading: true,
      );
      await _repository.updateOrderGroup(
        _storeId,
        state.data.copyWith(
          orders: state.data.orders
              .map(
                (e) => e.copyWith(status: DeliveryStatus.cancelled),
              )
              .toList(),
        ),
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
      );
      return Future.error(e);
    }
  }

  Future<void> acceptOrder() async {
    try {
      state = state.copyWith(
        loading: true,
      );
      await _repository.updateOrderGroup(
        _storeId,
        state.data.copyWith(
          orders: state.data.orders
              .map(
                (e) => e.copyWith(status: DeliveryStatus.outForDelivery),
              )
              .toList(),
        ),
      );
      state = state.copyWith(
        loading: false,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
      );
      return Future.error(e);
    }
  }
}
