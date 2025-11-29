// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:delivery/core/api_config.dart';
import 'package:delivery/features/auth/enums/social.dart';
import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/components/phone_field.dart';
import 'package:delivery/features/components/svg_icon.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:delivery/utils/validators.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);

    final formKey = useRef(GlobalKey<FormState>());

    final subscription =
        useRef<StreamSubscription<GoogleSignInAccount?>?>(null);

    void handleGoogleToken(GoogleSignInAccount account) async {
      final token = await account.authentication;
      if (token.idToken != null) {
        try {
          final message =
              await notifier.startSocialAuth(Social.google, token.idToken!);
          context.message(message);
          Future.delayed(Duration.zero, () {
            context.go('/');
          });
        } catch (e) {
          notifier.google.signOut();
          context.error(e);
        }
      }
    }

    useEffect(() {
      return subscription.value?.cancel;
    });

    return LayoutBuilder(builder: (context, ctx) {
      return Scaffold(
        backgroundColor: context.scheme.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKey.value,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: ctx.maxHeight / 12,
                  ),
                  Center(
                    child: SvgPicture.asset(
                      APIConfig.loginLogoName,
                      height: 48,
                    ),
                  ),
                  SizedBox(
                    height: ctx.maxHeight / 24,
                  ),
                  // if (!notifier.isLogin) ...[
                  //   Text(
                  //     labels.name,
                  //     style: context.style.titleSmall,
                  //   ),
                  //   const SizedBox(height: 8),
                  //   TextFormField(
                  //     textCapitalization: TextCapitalization.words,
                  //     enabled: !state.loading,
                  //     initialValue: state.name,
                  //     onChanged: notifier.nameChanged,
                  //     decoration: InputDecoration(
                  //       hintText: 'Enter your name',
                  //       border: const UnderlineInputBorder(),
                  //     ),
                  //   ),
                  // ],
                  const SizedBox(height: 24),
                  if (state.phoneMode) ...[
                    Text(
                      labels.mobileNumber,
                      style: context.style.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    PhoneField(
                      enabled: !state.loading,
                      initialPhone: state.phoneNumber,
                      initialCountryCode: state.countryCode,
                      onPhoneChanged: notifier.phoneNumberChanged,
                      onCountryCodeChanged: notifier.countryCodeChanged,
                    ),
                  ] else ...[
                    Text(
                      labels.email,
                      style: context.style.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      enabled: !state.loading,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      initialValue: state.email,
                      onChanged: (value) => notifier.emailChanged(value),
                      decoration: InputDecoration(
                        hintText: labels.enterYourEmail,
                        border: const UnderlineInputBorder(),
                      ),
                      validator: Validators.email,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      labels.password,
                      style: context.style.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      enabled: !state.loading,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      initialValue: state.password,
                      onChanged: notifier.passwordChanged,
                      obscureText: state.obscurePassword,
                      decoration: InputDecoration(
                        hintText: labels.enterYourPassword,
                        border: const UnderlineInputBorder(),
                        suffixIcon: IconButton(
                          tooltip: state.obscurePassword
                              ? "Show passowrd"
                              : "Hide passowrd ",
                          onPressed: notifier.togglePasswordVisibility,
                          icon: Icon(state.obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  if (!notifier.isLogin) ...[
                    Row(
                      children: [
                        Checkbox(
                          value: state.termsAccepted,
                          onChanged: state.loading
                              ? null
                              : (v) {
                                  notifier.termsAcceptedChanged(v ?? false);
                                },
                        ),
                        Text(
                          labels.iAcceptTerms,
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (!state.phoneMode && notifier.isLogin)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton(
                            onPressed: () {
                              context.go('/forgot-password');
                            },
                            child: Text(labels.forgotPassword)),
                      ],
                    ),

                  const SizedBox(height: 16),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.all(24),
                    ),
                    onPressed: notifier.enabled && !state.loading
                        ? () async {
                            if (formKey.value.currentState!.validate()) {
                              try {
                                if (state.phoneMode) {
                                  final message =
                                      await notifier.startPhoneAuth();
                                  if (message != null) {
                                    context.message(message);
                                  }
                                  if (ref.read(sessionProvider) != null) {
                                    context.go('/');
                                  } else {
                                    context.push('/verify');
                                  }
                                } else {
                                  final message =
                                      await notifier.startEmailAuth();
                                  if (message != null) {
                                    context.message(message);
                                  }
                                  if (ref.read(sessionProvider) != null) {
                                    context.go('/');
                                  } else {
                                    context.push('/verify');
                                  }
                                }
                              } catch (e) {
                                context.error(e);
                              }
                            }
                          }
                        : null,
                    child: LoadingButtonTextWrapper(
                      loading: state.loading,
                      child: Text(
                        notifier.isLogin ? labels.login : labels.signUp,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    labels.orContinueWith,
                    textAlign: TextAlign.center,
                    style: context.style.bodyMedium!.copyWith(
                      color: context.scheme.outline,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: state.phoneMode ? 3 : 4,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 24),
                            backgroundColor: context.scheme.background,
                            foregroundColor: context.scheme.onBackground,
                            elevation: 0,
                          ),
                          onPressed: state.loading
                              ? null
                              : () async {
                                  notifier.toggleMode();
                                },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgIcon(state.phoneMode
                                  ? IconAssets.email
                                  : IconAssets.mobileNumber),
                              const SizedBox(width: 8),
                              Text(
                                state.phoneMode
                                    ? labels.email
                                    : labels.mobileNumber,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 3,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 24),
                            backgroundColor: context.scheme.background,
                            foregroundColor: context.scheme.onBackground,
                            elevation: 0,
                          ),
                          onPressed: state.loading
                              ? null
                              : () async {
                                  if (!state.termsAccepted &&
                                      !notifier.isLogin) {
                                    context.message(
                                        'Please accept Terms and Conditions before proceeding with Google');

                                    return;
                                  }
                                  final GoogleSignInAccount? account =
                                      notifier.google.currentUser;
                                  if (account != null) {
                                    handleGoogleToken(account);
                                  } else {
                                    subscription.value = notifier
                                        .google.onCurrentUserChanged
                                        .listen((account) {
                                      if (account != null) {
                                        handleGoogleToken(account);
                                      }
                                    });
                                    notifier.google.signInSilently();
                                  }
                                },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                Assets.google,
                                height: 24,
                                width: 24,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                labels.google,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // const SizedBox(width: 8),
                      // Expanded(
                      //   flex: 3,
                      //   child: FilledButton(
                      //     style: FilledButton.styleFrom(
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 12, vertical: 24),
                      //       backgroundColor: context.scheme.background,
                      //       foregroundColor: context.scheme.onBackground,
                      //       elevation: 0,
                      //     ),
                      //     onPressed: state.loading
                      //         ? null
                      //         : () async {
                      //             if (!state.termsAccepted &&
                      //                 !notifier.isLogin) {
                      //               context.message(
                      //                   'Please accept Terms and Conditions before proceeding with FaceBook');
                      //               return;
                      //             }
                      //             try {
                      //               final message =
                      //                   await notifier.startFacebookAuth();
                      //               if (message != null) {
                      //                 context.message(message);
                      //               }
                      //               Future.delayed(Duration.zero, () {
                      //                 context.go('/');
                      //               });
                      //             } catch (e) {
                      //               context.error(e);
                      //             }
                      //           },
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         SvgPicture.asset(
                      //           Assets.facebook,
                      //           height: 24,
                      //           width: 24,
                      //         ),
                      //         const SizedBox(width: 8),
                      //         Text(
                      //           labels.facebook,
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // web.renderButton(
                  //   configuration: web.GSIButtonConfiguration(
                  //     size: web.GSIButtonSize.large,
                  //   ),
                  // ),
                  const SizedBox(height: 20),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: notifier.isLogin
                          ? labels.dontHaveAnAccount
                          : labels.alreadyHaveAnAccounts,
                      style: context.style.bodyMedium?.copyWith(
                        color: context.scheme.outline,
                      ),
                      children: [
                        TextSpan(
                          text: notifier.isLogin
                              ? " ${labels.getStarted}"
                              : " ${labels.login}",
                          style: context.style.labelLarge!.copyWith(
                            color: context.scheme.primary,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.go(
                                  notifier.isLogin ? '/register' : '/login');
                            },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}