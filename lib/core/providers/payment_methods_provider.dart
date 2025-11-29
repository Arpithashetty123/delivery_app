import 'package:delivery/core/models/payment_methods_response.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'payment_methods_provider.g.dart';

@riverpod
FutureOr<PaymentMethodsResponse> paymentMethods(
  PaymentMethodsRef ref, {
  required String storeId,
  required String customerId,
  required String orderId,
  bool? retry,
}) {
  print(
      '🚀 Payment Methods API called: storeId=$storeId, customerId=$customerId, orderId=$orderId, retry=${retry ?? false}');

  // Add caching to prevent multiple calls
  return ref.read(orderRepositoryProvider).getPaymentMethods(
        storeId: storeId,
        customerId: customerId,
        orderId: orderId,
        retry: retry ?? false, // Default to false to prevent automatic retry
      );
}
