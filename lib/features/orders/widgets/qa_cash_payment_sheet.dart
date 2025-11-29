import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:delivery/core/models/payment_methods_response.dart';
import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/complete_order_request.dart';
import 'package:delivery/core/providers/payment_methods_provider.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/components/async_widget.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:dio/dio.dart';
import 'package:share_plus/share_plus.dart';

class QACashPaymentSheet extends HookConsumerWidget {
  final OrderGroup orderGroup;

  const QACashPaymentSheet({
    super.key,
    required this.orderGroup,
  });

  Future<void> _shareQRCode(
      String? qrCodeData, String paymentGatewayType) async {
    if (qrCodeData == null || qrCodeData.isEmpty) {
      return;
    }

    try {
      // Remove data:image/png;base64, prefix if present
      String base64String = qrCodeData;
      if (qrCodeData.contains(',')) {
        base64String = qrCodeData.split(',')[1];
      }

      // Decode base64 to bytes
      final bytes = base64Decode(base64String);
      final image = Uint8List.fromList(bytes);

      // Create a temporary file path for sharing
      final tempDir = await Directory.systemTemp.createTemp('qr_share');
      final file = File('${tempDir.path}/qr_code.png');
      await file.writeAsBytes(image);

      // Share the QR code image
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'QR Code for ${paymentGatewayType} Payment',
      );
    } catch (e) {
      // If sharing fails, show a snackbar or handle the error
      print('Error sharing QR code: $e');
    }
  }

  Widget _buildQRCodeImage(String? qrCodeData) {
    if (qrCodeData == null || qrCodeData.isEmpty) {
      return const Center(
        child: Text(
          'QR CODE\n(NO DATA)',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    try {
      // Remove data:image/png;base64, prefix if present
      String base64String = qrCodeData;
      if (qrCodeData.contains(',')) {
        base64String = qrCodeData.split(',')[1];
      }

      // Decode base64 to bytes
      final bytes = base64Decode(base64String);
      final image = Uint8List.fromList(bytes);

      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.memory(
          image,
          width: 200,
          height: 200,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Text(
                'QR CODE\n(ERROR)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      );
    } catch (e) {
      return const Center(
        child: Text(
          'QR CODE\n(INVALID)',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPayment = useState<String?>(null);
    final isCompleting = useState<bool>(false);
    final errorMessage = useState<String?>(null);
    final retryFlag = useState<bool>(false);
    final onlinePaymentCompleted = useState<bool>(false);
    final onlinePaymentMessage = useState<String?>(null);

    // Get API parameters
    final storeId = ref.read(selectedProvider)!.storeId;
    final customerId = orderGroup.customer.id;
    final orderId = orderGroup.orders.first.id;

    // Function to complete order
    Future<void> _completeOrder() async {
      if (selectedPayment.value == null) return;

      isCompleting.value = true;
      errorMessage.value = null;

      try {
        final orderRepo = ref.read(orderRepositoryProvider);
        final currentOrder = orderGroup.orders.first;

        String paymentType;
        switch (selectedPayment.value) {
          case 'Cash':
            paymentType = 'cashOnDelivery';
            break;
          case 'QRCode':
            paymentType = 'online';
            break;
          default:
            paymentType = 'cashOnDelivery';
        }

        final request = CompleteOrderRequest(
          orderId: currentOrder.id,
          storeId: storeId,
          partnerId:
              ref.read(selectedProvider)!.id, // Use selected provider's ID
          deliveryId: currentOrder.deliveryId, // Use order's deliveryId
          customerId: customerId,
          paymentType: paymentType,
        );

        final response = await orderRepo.completeOrder(body: request);

        if (response.status) {
          // Check if there's an error in the data field first
          if (response.data.status == "error") {
            // Show error message from data field
            errorMessage.value = response.data.message;
          } else if (response.data.message ==
                  "Payment completed successfully" ||
              response.message == "Payment completed successfully") {
            // Online payment completed - show success message and enable completion
            onlinePaymentCompleted.value = true;
            onlinePaymentMessage.value = response.data.message.isNotEmpty
                ? response.data.message
                : response.message;
            // Don't close the modal yet, let user complete the order
          } else {
            // Regular success - close sheet and return to OrderPage
            Navigator.pop(context, selectedPayment.value);
          }
        } else {
          // Show error message with retry option - DON'T close modal
          errorMessage.value = response.message;
        }
      } catch (e) {
        if (e is DioException) {
          final errorData = e.response?.data;
          if (errorData is Map<String, dynamic>) {
            // Try to get message from nested data object first
            final nestedData = errorData['data'];
            if (nestedData is Map<String, dynamic> &&
                nestedData['message'] != null) {
              errorMessage.value = nestedData['message'];
            } else {
              // Fallback to top-level message
              errorMessage.value = errorData['message'] ??
                  e.message ??
                  'Failed to complete order';
            }
          } else {
            errorMessage.value = e.message ?? 'Failed to complete order';
          }
        } else {
          errorMessage.value = e.toString();
        }
      } finally {
        isCompleting.value = false;
      }
    }

    // Function to complete order after online payment success
    Future<void> _completeOrderAfterOnlinePayment() async {
      isCompleting.value = true;
      errorMessage.value = null;

      try {
        final orderRepo = ref.read(orderRepositoryProvider);
        final currentOrder = orderGroup.orders.first;

        final request = CompleteOrderRequest(
          orderId: currentOrder.id,
          storeId: storeId,
          partnerId: ref.read(selectedProvider)!.id,
          deliveryId: currentOrder.deliveryId,
          customerId: customerId,
          paymentType: 'online', // Online payment type
        );

        final response = await orderRepo.completeOrder(body: request);

        if (response.status) {
          // Check if there's an error in the data field
          if (response.data.status == "error") {
            // Show error message from data field
            errorMessage.value = response.data.message;
          } else {
            // Final success - close sheet and return to OrderPage
            Navigator.pop(context, 'QRCode');
          }
        } else {
          // Show error message
          errorMessage.value = response.message;
        }
      } catch (e) {
        if (e is DioException) {
          final errorData = e.response?.data;
          if (errorData is Map<String, dynamic>) {
            final nestedData = errorData['data'];
            if (nestedData is Map<String, dynamic> &&
                nestedData['message'] != null) {
              errorMessage.value = nestedData['message'];
            } else {
              errorMessage.value = errorData['message'] ??
                  e.message ??
                  'Failed to complete order';
            }
          } else {
            errorMessage.value = e.message ?? 'Failed to complete order';
          }
        } else {
          errorMessage.value = e.toString();
        }
      } finally {
        isCompleting.value = false;
      }
    }

    // Watch the payment methods provider
    return SafeArea(
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Builder(
            builder: (context) {
              print(
                  '🔄 Payment methods provider called with retry: ${retryFlag.value}');
              return AsyncWidget(
                value: ref.watch(paymentMethodsProvider(
                  storeId: storeId,
                  customerId: customerId,
                  orderId: orderId,
                  retry: retryFlag.value,
                )),
                data: (paymentMethods) {
                  final paymentData = paymentMethods.data;
                  final hasPaymentMessage =
                      paymentMethods.message.contains('PENDING already exists');

                  // Check if this is an online payment completion response
                  if (paymentMethods.message ==
                          "Payment completed successfully" ||
                      (paymentData.message != null &&
                          paymentData.message ==
                              "Payment completed successfully")) {
                    onlinePaymentCompleted.value = true;
                    onlinePaymentMessage.value = paymentMethods.message;
                  }

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header with close button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Choose Payment Method',
                              style: context.style.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(
                                Icons.close,
                                color: context.scheme.onSurfaceVariant,
                              ),
                              style: IconButton.styleFrom(
                                padding: const EdgeInsets.all(8),
                                minimumSize: const Size(24, 24),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                            ),
                          ],
                        ),

                        // Show message if payment already exists
                        if (hasPaymentMessage) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: context.scheme.primaryContainer
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: context.scheme.primary.withOpacity(0.3),
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      size: 16,
                                      color: context.scheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Payment Already Initiated',
                                        style:
                                            context.style.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: context.scheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'A payment for this order is already in progress. You can continue with cash or retry online payment.',
                                  style: context.style.bodySmall?.copyWith(
                                    color: context.scheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 08),
                              ],
                            ),
                          ),
                        ],

                        if (hasPaymentMessage) ...[
                          TextButton(
                            onPressed: () {
                              retryFlag.value = true;
                            },
                            child: const Text(
                              'Get New QR Code',
                              style: TextStyle(
                                color: Colors.black,
                                decoration: TextDecoration.underline,
                                decorationColor:
                                    Colors.black, // 👈 Ensures underline is blue
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),

                        // Show Cash on Delivery option if available
                        if (paymentData.cashOnDelivery == true) ...[
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: selectedPayment.value == 'Cash'
                                    ? context.scheme.primary
                                    : context.scheme.outlineVariant,
                                width: selectedPayment.value == 'Cash' ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              color: selectedPayment.value == 'Cash'
                                  ? context.scheme.primaryContainer
                                      .withOpacity(0.1)
                                  : null,
                            ),
                            child: RadioListTile<String>(
                              value: 'Cash',
                              groupValue: selectedPayment.value,
                              onChanged: (value) {
                                selectedPayment.value = value;
                              },
                              title: Row(
                                children: [
                                  Icon(
                                    Icons.money_rounded,
                                    size: 20,
                                    color: context.scheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Cash on Delivery',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                              activeColor: context.scheme.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Show QR Code option if online payment is available
                        if (paymentData.onlinePayment == true) ...[
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: selectedPayment.value == 'QRCode'
                                    ? context.scheme.primary
                                    : context.scheme.outlineVariant,
                                width:
                                    selectedPayment.value == 'QRCode' ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              color: selectedPayment.value == 'QRCode'
                                  ? context.scheme.primaryContainer
                                      .withOpacity(0.1)
                                  : null,
                            ),
                            child: RadioListTile<String>(
                              value: 'QRCode',
                              groupValue: selectedPayment.value,
                              onChanged: (value) {
                                selectedPayment.value = value;
                              },
                              title: Row(
                                children: [
                                  Icon(
                                    Icons.qr_code,
                                    size: 20,
                                    color: context.scheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'QR Code Payment (${paymentData?.onlinePaymentData?.paymentGatewayType ?? 'Online'})',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                              activeColor: context.scheme.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Show QR Code content inline when QR is selected
                        if (selectedPayment.value == 'QRCode') ...[
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: context.scheme.outline),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.qr_code,
                                      size: 20,
                                      color: context.scheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'QR Code',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const Spacer(),
                                    GestureDetector(
                                      onTap: () => _shareQRCode(
                                        paymentData?.onlinePaymentData?.qrCode,
                                        paymentData?.onlinePaymentData
                                                ?.paymentGatewayType ??
                                            'Online',
                                      ),
                                      child: Icon(
                                        Icons.share,
                                        size: 20,
                                        color: context.scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  width: 200,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.black),
                                    color: Colors.grey[100],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: _buildQRCodeImage(
                                      paymentData?.onlinePaymentData?.qrCode),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Payment Gateway: ${paymentData?.onlinePaymentData?.paymentGatewayType ?? 'Online'}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ],

                        // Show online payment success message
                        if (onlinePaymentCompleted.value) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: context.scheme.primaryContainer
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: context.scheme.primary.withOpacity(0.3),
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline,
                                      size: 16,
                                      color: context.scheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Online Payment Successful',
                                        style:
                                            context.style.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: context.scheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],

                        // Show error message if completion failed
                        if (errorMessage.value != null) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  errorMessage.value!,
                                  style: context.style.bodySmall?.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        if (errorMessage.value != null) ...[
                          const SizedBox(height: 08),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () {
                                  retryFlag.value = true;
                                  errorMessage.value = null;
                                },
                                child: const Text(
                                  'Get New QR Code',
                                  style: TextStyle(
                                    color: Colors.black,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors
                                        .black, // 👈 Ensures underline is blue
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: (selectedPayment.value != null ||
                                      onlinePaymentCompleted.value) &&
                                  !isCompleting.value
                              ? () async {
                                  if (onlinePaymentCompleted.value) {
                                    // Complete order after online payment success
                                    await _completeOrderAfterOnlinePayment();
                                  } else if (selectedPayment.value == 'Cash') {
                                    // Show cash confirmation dialog
                                    final labels = context.labels;
                                    final confirmed = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text(labels.completeOrderQ),
                                        content: Text(
                                            labels.confirmIfYouHaveReceive(
                                                "${orderGroup.cashToBeCollected}")),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                            child: Text(labels.no),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                            child: Text(labels.yes),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (confirmed == true) {
                                      await _completeOrder();
                                    }
                                  } else {
                                    // For QR Code, complete directly
                                    await _completeOrder();
                                  }
                                }
                              : null,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isCompleting.value
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text(
                                  onlinePaymentCompleted.value
                                      ? 'Complete Order'
                                      : selectedPayment.value == 'Cash'
                                          ? 'Confirm Cash Payment'
                                          : selectedPayment.value == 'QRCode'
                                              ? 'Complete QR Payment'
                                              : 'Complete Order',
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                                ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
