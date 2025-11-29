import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../utils/validators.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordPage extends HookConsumerWidget {
  const ResetPasswordPage({super.key});

  static const route = "/reset-password";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useRef(GlobalKey<FormState>());
    final labels = context.labels;
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);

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
                          child: Form(
                            key: formKey.value,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        labels.resetPassword,
                                        style: context.style.titleLarge,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  labels.newPassword,
                                  style: context.style.titleSmall!,
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  enabled: true,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  initialValue: state.password,
                                  obscureText: state.obscurePassword,
                                  onChanged: (value) =>
                                      notifier.passwordChanged(value),
                                  decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                      tooltip: state.obscurePassword
                                          ? "Show passowrd"
                                          : "Hide passowrd ",
                                      onPressed:
                                          notifier.togglePasswordVisibility,
                                      icon: Icon(state.obscurePassword
                                          ? Icons.visibility_off
                                          : Icons.visibility),
                                    ),
                                    hintText: labels.enterNewPassword,
                                    border: InputBorder.none,
                                  ),
                                  validator: Validators.required,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  labels.confirmNewPassword,
                                  style: context.style.titleSmall!,
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  enabled: true,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  initialValue: state.confirmPassword,
                                  obscureText: state.obscureConfirmPassword,
                                  onChanged: (value) =>
                                      notifier.confirmPasswordChanged(value),
                                  decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                      tooltip: state.obscureConfirmPassword
                                          ? "Show passowrd"
                                          : "Hide passowrd ",
                                      onPressed: notifier
                                          .toggleConfirmPasswordVisibility,
                                      icon: Icon(state.obscureConfirmPassword
                                          ? Icons.visibility_off
                                          : Icons.visibility),
                                    ),
                                    hintText: labels.enterNewPassword,
                                    border: InputBorder.none,
                                  ),
                                  validator: (value) {
                                    return (state.password.crim != null &&
                                            state.confirmPassword?.crim != null)
                                        ? (state.password !=
                                                state.confirmPassword
                                            ? "Passwords does not match"
                                            : null)
                                        : 'Required';
                                  },
                                ),
                                const Spacer(),
                                FilledButton.tonal(
                                  onPressed: state.loading
                                      ? null
                                      : () async {
                                          if (formKey.value.currentState!
                                              .validate()) {
                                            try {
                                              await notifier.resetPassword();

                                              context.go(
                                                  '/');
                                            } catch (e) {
                                              context.error(e);
                                            }
                                          }
                                        },
                                  style: FilledButton.styleFrom(
                                    backgroundColor:
                                        context.scheme.onBackground,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 48, vertical: 20),
                                  ),
                                  child: LoadingButtonTextWrapper(
                                    loading: state.loading,
                                    child: Text(
                                      labels.resetPassword,
                                      style: TextStyle(
                                          color: context.scheme.onPrimary),
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
