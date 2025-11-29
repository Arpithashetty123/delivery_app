import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../utils/assets.dart';

class ResetPasswordSuccessfulPage extends HookConsumerWidget {
  const ResetPasswordSuccessfulPage({super.key});

  static const route = "/reset-password-successful";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    return LayoutBuilder(
        builder: (context, ctx) => Scaffold(
              backgroundColor: context.scheme.surface,
              body: Stack(
                children: [
                  Center(
                    child: SizedBox(
                      height: context.large ? 400 : null,
                      width: context.large ? (947 / 2) : null,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 60),
                              Center(
                                child: SvgPicture.asset(
                                    IconAssets.resetPasswordSuccessful),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        labels.passwordResetSuccessful,
                                        style: context.style.titleLarge,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Center(
                                child: Text(
                                  labels.yourPasswordHasBeenSuccessfullyReset,
                                  style: context.style.titleSmall!
                                      .copyWith(color: context.scheme.outline),
                                ),
                              ),
                              Center(
                                child: Text(
                                  labels.clickBelowtToLogIn,
                                  style: context.style.titleSmall!
                                      .copyWith(color: context.scheme.outline),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Spacer(),
                              FilledButton.tonal(
                                onPressed: () {
                                  context.push('/');
                                },
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 48, vertical: 20),
                                ),
                                child: Text(
                                  labels.backToLogin,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ));
  }
}
