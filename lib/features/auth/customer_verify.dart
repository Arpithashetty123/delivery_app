import 'package:delivery/core/models/location.dart';
import 'package:delivery/core/models/otp_response.dart';
import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/repositories/order_repository.dart';
import 'package:delivery/core/services/order_completion_service.dart';
import 'package:delivery/features/auth/widgets/resend_view.dart';
import 'package:delivery/features/components/pinput_field.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';


class CustomerVerify extends HookConsumerWidget {
  final OtpResponse? otpResponse;
  final DateTime otpSentAt;
  final OrderGroup? orderGroup;
  final VoidCallback? onVerificationSuccess;
  final VoidCallback? onVerificationFailure;

  const CustomerVerify({
    super.key,
    this.otpResponse,
    required this.otpSentAt,
    this.orderGroup,
    this.onVerificationSuccess,
    this.onVerificationFailure,
  });

  static const route = "/CustomerVerify";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otpController = useTextEditingController();
    final orderRepo = ref.read(orderRepositoryProvider);
    final isLoading = useState(false);
    final verificationAttempts = useState(0);
    final maxAttempts = 3;
    final isBlocked = useState(false);
    final isOtpVerified = useState(false);


    // Listen to OTP controller changes
    useEffect(() {
      void listener() {
        final newText = otpController.text;
        // Auto-verify when 4 digits are entered
        if (newText.length == 4 && !isLoading.value && !isBlocked.value && !isOtpVerified.value) {
          Future.delayed(const Duration(milliseconds: 100), () {
            if (otpController.text.length == 4 && !isOtpVerified.value) {
              verifyOtp(context, ref, otpController, isLoading, verificationAttempts, maxAttempts, isBlocked, isOtpVerified, orderRepo, otpResponse, onVerificationSuccess, onVerificationFailure);
            }
          });
        }
      }
      
      otpController.addListener(listener);
      return () => otpController.removeListener(listener);
    }, []);

    // Reset OTP field when widget rebuilds
    useEffect(() {
      otpController.clear();
      isOtpVerified.value = false;
    }, []);

    // Show warning if user is blocked
    if (isBlocked.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (isBlocked.value) {
          context.message("Account temporarily blocked due to multiple failed attempts. Please try again later.");
        }
      });
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: isLoading.value ? null : () => context.go('/'),
        ),
        centerTitle: false,
        title: const Text(
          'Verify OTP',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Enter the OTP sent to',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '${otpResponse?.countryCode ?? ''} ${otpResponse?.phone ?? ''}',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: Theme.of(context).colorScheme.outline),
              ),
              const SizedBox(height: 32),
              
              // Show warning if blocked
              if (isBlocked.value) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.errorContainer,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        color: Theme.of(context).colorScheme.error,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Too many failed attempts. Please try again later.',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
              
              PinPutField(
                length: 4,
                autofocus: !isBlocked.value,
                controller: otpController,
                onCompleted: isBlocked.value ? null : (v) {},
              ),
              const SizedBox(height: 16),

              // Show OTP verification status
              if (isOtpVerified.value) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.green,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'OTP Verified Successfully! You can now complete the order.',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Show remaining attempts
              if (verificationAttempts.value > 0 && !isBlocked.value) ...[
                Text(
                  'Attempts remaining: ${maxAttempts - verificationAttempts.value}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.outline,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // ResendView widget
              ResendView(
                otpSentAt: otpSentAt,
                resendOTP: isBlocked.value ? null : () => resendOtp(context, orderRepo, isLoading, verificationAttempts, isBlocked, otpController, orderGroup, context.message),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FilledButton(
          onPressed: (isLoading.value || !isOtpVerified.value) 
              ? null 
              : () async {
                  if (orderGroup != null) {
                    await _completeOrder(context, ref, orderGroup!, onVerificationFailure);
                  } else {
                    context.message('No order data available');
                  }
                },
          child: isLoading.value
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Complete Order'),
        ),
      ),
    );
  }
}

Future<void> _completeOrder(BuildContext context, WidgetRef ref, OrderGroup orderGroup, VoidCallback? onVerificationFailure) async {
  await OrderCompletionService.completeOrder(
    context: context,
    ref: ref,
    orderGroup: orderGroup,
    onFailure: onVerificationFailure,
  );
}

Future<void> verifyOtp(
  BuildContext context,
  WidgetRef ref,
  TextEditingController otpController,
  ValueNotifier<bool> isLoading,
  ValueNotifier<int> verificationAttempts,
  int maxAttempts,
  ValueNotifier<bool> isBlocked,
  ValueNotifier<bool> isOtpVerified,
  OrderRepository orderRepo,
  OtpResponse? otpResponse,
  VoidCallback? onVerificationSuccess,
  VoidCallback? onVerificationFailure,
) async {
  if (isLoading.value || isBlocked.value) {
    return;
  }

  final otp = otpController.text.trim();
  if (otp.isEmpty) {
    context.message("Please enter the OTP");
    return;
  }

  if (otp.length != 4) {
    context.message("Please enter the complete 4-digit OTP");
    return;
  }

  if (!RegExp(r'^[0-9]{4}$').hasMatch(otp)) {
    context.message("OTP should contain only numbers");
    return;
  }

  if (verificationAttempts.value >= maxAttempts) {
    isBlocked.value = true;
    context.message("Too many failed attempts. Please try again later.");
    return;
  }

  isLoading.value = true;

  try {
    if (otpResponse?.phone == null || otpResponse!.phone.isEmpty) {
      throw Exception("Invalid phone number");
    }

    if (otpResponse?.countryCode == null || otpResponse!.countryCode.isEmpty) {
      throw Exception("Invalid country code");
    }

    final params = VerifyDeliveryOtp(
      otp: otp,
      countryCode: otpResponse!.countryCode,
      identity: otpResponse!.phone,
    );

    final response = await orderRepo.verifyDeliveryOtp(params);
    final data = response.data;

    if (data != null) {
      final message = data['message']?.toString() ?? '';
      final isSuccess = message.toLowerCase().contains('successfully') ||
                       message.toLowerCase().contains('success') ||
                       message.toLowerCase().contains('verified');

      if (isSuccess) {
        context.message('OTP Verified Successfully');
        verificationAttempts.value = 0;
        isOtpVerified.value = true;
        onVerificationSuccess?.call();
      } else {
        verificationAttempts.value++;
        context.message(message.isNotEmpty ? message : 'OTP verification failed');
        onVerificationFailure?.call();
        isOtpVerified.value = false;
        otpController.clear();
      }
    } else {
      verificationAttempts.value++;
      context.message('Failed to verify OTP. Please try again.');
      onVerificationFailure?.call();
      isOtpVerified.value = false;
      otpController.clear();
    }
  } on DioException catch (e) {
    verificationAttempts.value++;
    String errorMessage;
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        errorMessage = "Connection timeout. Please check your internet connection.";
        break;
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 400) {
          errorMessage = "Invalid OTP. Please check and try again.";
        } else if (e.response?.statusCode == 429) {
          errorMessage = "Too many attempts. Please wait before trying again.";
        } else if (e.response?.statusCode == 500) {
          errorMessage = "Server error. Please try again later.";
        } else {
          errorMessage = e.message ?? "Verification failed. Please try again.";
        }
        break;
      case DioExceptionType.cancel:
        errorMessage = "Request cancelled.";
        break;
      case DioExceptionType.connectionError:
        errorMessage = "No internet connection. Please check your network.";
        break;
      default:
        errorMessage = e.message ?? "An error occurred. Please try again.";
    }
    context.message(errorMessage);
    onVerificationFailure?.call();
    isOtpVerified.value = false;
    otpController.clear();
  } catch (e) {
    verificationAttempts.value++;
    context.message('An unexpected error occurred: ${e.toString()}');
    onVerificationFailure?.call();
    isOtpVerified.value = false;
    otpController.clear();
  } finally {
    isLoading.value = false;
  }
}

Future<void> resendOtp(
  BuildContext context,
  OrderRepository orderRepo,
  ValueNotifier<bool> isLoading,
  ValueNotifier<int> verificationAttempts,
  ValueNotifier<bool> isBlocked,
  TextEditingController otpController,
  OrderGroup? orderGroup,
  void Function(String) showMessage,
) async {
  if (isLoading.value) {
    return;
  }

  try {
    if (orderGroup?.customer.id == null) {
      showMessage("Invalid customer data");
      return;
    }

    isLoading.value = true;
    await orderRepo.sendDeliveryOtp(customerId: orderGroup!.customer.id);
    showMessage('OTP resent successfully');
    verificationAttempts.value = 0;
    isBlocked.value = false;
    otpController.clear();
  } on DioException catch (e) {
    String errorMessage;
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        errorMessage = "Connection timeout. Please check your internet connection.";
        break;
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 429) {
          errorMessage = "Too many resend attempts. Please wait before trying again.";
        } else if (e.response?.statusCode == 500) {
          errorMessage = "Server error. Please try again later.";
        } else {
          errorMessage = e.message ?? "Failed to resend OTP.";
        }
        break;
      case DioExceptionType.connectionError:
        errorMessage = "No internet connection. Please check your network.";
        break;
      default:
        errorMessage = e.message ?? "Failed to resend OTP.";
    }
    showMessage(errorMessage);
  } catch (e) {
    showMessage('Failed to resend OTP: ${e.toString()}');
  } finally {
    isLoading.value = false;
  }
}