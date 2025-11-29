// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/auth/widgets/resend_view.dart';
import 'package:delivery/features/components/loading_layer.dart';
import 'package:delivery/features/providers/router_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:otp_autofill/otp_autofill.dart';

import '../../utils/assets.dart';
import '../components/pinput_field.dart';

// class SampleStrategy extends OTPStrategy {
//   @override
//   Future<String> listenForCode() {
//     return Future.delayed(
//       const Duration(seconds: 4),
//       () => 'AppInsight: Your code is 123456 FGC2NNQJAaW - Grocbay',
//     );
//   }
// }

class VerifyPage extends HookConsumerWidget {
  const VerifyPage({super.key, this.reset = false});

  static const route = "/verify";
    final bool reset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);

    print("valiueee"+state.toString());

    // final otpController = useRef(
    //   kIsWeb || !Platform.isAndroid
    //       ? null
    //       : OTPTextEditController(
    //           codeLength: 6,
    //           onCodeReceive: (v) async {},
    //         )
    //     ?..startListenUserConsent(
    //       (code) {
    //         final exp = RegExp(r'(\d{6})');
    //         return exp.stringMatch(code ?? '') ?? '';
    //       },
    //       strategies: [],
    //     ),
    // );

    return LoadingLayer(
      loading: state.loading,
      child: LayoutBuilder(
        builder: (context, ctx) => Scaffold(
          backgroundColor: context.scheme.surface,
          appBar: AppBar(
            centerTitle: false,
            title: Text(
              labels.otpVerification,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: ctx.maxHeight / 15),
                  Text(
                    labels.weHaveSent,
                    style: context.style.bodyLarge?.copyWith(
                      color: context.scheme.outline,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          state.phoneMode
                              ? "${state.countryCode} ${state.phoneNumber}"
                              : state.email,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.style.titleLarge?.copyWith(
                            color: context.scheme.primary,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          context.go('/login');
                        },
                        icon: SvgPicture.asset(
                          IconAssets.editIcon,
                        ),
                      ),
                    ],
                  ),

                  // SizedBox(height: context.size_.height / 20),
                  // Text(
                  //   labels.enterYourOtp,
                  //   style: TextStyle(
                  //     color: context.scheme.outline,
                  //   ),
                  // ),
                  const SizedBox(height: 32),
                  PinPutField(
                    autofocus: true,
                    // controller: otpController.value,
                    onCompleted: (v) async {
                      try {
                        final res = await notifier.verifyOtp(v);
                        context.message(res);
                         if (reset) {
                        
                                context.go('/reset-password');
                              } else {
                                ref.read(routerProvider).refresh();
                              }
                       
                        ref.read(routerProvider).refresh();
                      } catch (e) {
                        context.error(e);
                      }
                    },
                  ),
                  SizedBox(height: context.size_.height / 20),
                  // ResendView(
                  //   otpSentAt: state.otpSentAt!,
                  //   resendOTP: () => notifier.startPhoneAuth(isResendOTP: true),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
