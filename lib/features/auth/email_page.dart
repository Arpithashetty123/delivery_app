// ignore_for_file: use_build_context_synchronously

import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class EmailPage extends HookConsumerWidget {
  const EmailPage({super.key});

  static const route = "/verify-email";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);
    return LayoutBuilder(
      builder: (context, ctx) => Scaffold(
        backgroundColor: context.scheme.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: ctx.maxHeight / 15),
                SvgPicture.asset(
                  IconAssets.emailVerification,
                ),
                const SizedBox(height: 12),
                Text(labels.pleaseVerifyYourEmail,
                    style: context.style.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 12),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "",
                    children: labels
                        .youAreAlmostThereWeSentOnEmailTo(state.email)
                        .split('|')
                        .map(
                          (e) => TextSpan(
                            text: "$e ",
                            style: e.contains(state.email)
                                ? context.style.titleMedium!.copyWith(
                                    color: context.scheme.onBackground,
                                  )
                                : context.style.bodySmall!
                                    .copyWith(color: context.scheme.outline),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 16),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "",
                    children: labels.justClickOnTheLink
                        .split(labels.checkYourSpam)
                        .map(
                          (part) {
                            if (part == labels.checkYourSpam) {
                              return TextSpan(
                                text: part,
                                style: context.style.bodySmall!.copyWith(
                                  color: context.scheme.onBackground,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            } else {
                              return TextSpan(
                                text: part,
                                style: context.style.bodySmall!.copyWith(
                                  color: context.scheme.outline,
                                  height: 2,
                                ),
                              );
                            }
                          },
                        )
                        .expand(
                          (element) => [
                            element,
                            TextSpan(
                              text: labels.checkYourSpam,
                              style: context.style.bodySmall!.copyWith(
                                color: context.scheme.onBackground,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        )
                        .toList()
                      ..removeLast(),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  labels.stillCantFindTheEmail,
                  style: context.style.bodySmall?.copyWith(
                    color: context.scheme.outline,
                  ),
                ),
                //Back to Login
                const SizedBox(height: 16),
                FilledButton.tonal(
                  onPressed: state.loading
                      ? null
                      : () {
                          notifier.resendMail();
                          context
                              .message("Verification link sent successfully!");
                        },
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 48, vertical: 20),
                  ),
                  child: Text(labels.resendVerificationEmail),
                ),
                const SizedBox(height: 12),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "Back to",
                    style: context.style.bodySmall?.copyWith(
                      color: context.scheme.outline,
                    ),
                    children: [
                      TextSpan(
                          text: " Login",
                          style: context.style.labelMedium!.copyWith(
                              color: context.scheme.primary,
                              decoration: TextDecoration.underline),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.go('/login');
                            }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
