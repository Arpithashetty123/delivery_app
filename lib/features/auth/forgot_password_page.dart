import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../utils/validators.dart';
import 'providers/auth_notifier_provider.dart';

class ForgotPasswordPage extends HookConsumerWidget {
  const ForgotPasswordPage({super.key});

  static const route = "/forgot-password";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useRef(GlobalKey<FormState>());
    final labels = context.labels;
    final state = ref.watch(authNotifierProvider);
    final notifier = ref.read(authNotifierProvider.notifier);
    final successMessage = useState<String?>(null);
    final errorMessage = useState<String?>(null);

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
                                  labels.forgotPasswordTitle,
                                  style: context.style.titleLarge,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            labels
                                .enterYourEmailAddressAndWeWillSendResetInstructions,
                            style: context.style.titleSmall!
                                .copyWith(fontWeight: FontWeight.normal)
                                .copyWith(color: context.scheme.outline),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            labels.email,
                            style: context.style.titleSmall!,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            enabled: true,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            initialValue: state.email,
                            onChanged: (value) => notifier.emailChanged(value),
                            decoration: InputDecoration(
                              hintText: labels.enterYourEmail,
                              border: InputBorder.none,
                            ),
                            validator: Validators.email,
                          ),
                          const SizedBox(height: 4),
                          if (successMessage.value != null)
                            Text(
                              successMessage.value!,
                              style: context.style.titleSmall!
                                  .copyWith(color: Colors.green),
                            ),
                          if (errorMessage.value != null)
                            Text(
                              errorMessage.value!,
                              style: context.style.titleSmall!
                                  .copyWith(color: Colors.red),
                            ),
                          const Spacer(),
                          FilledButton.tonal(
                            onPressed: state.loading || state.email.isEmpty
                                ? null
                                : () async {
                                    if (formKey.value.currentState!
                                        .validate()) {
                                      try {
                                        final message =
                                            await notifier.forgotPassword();
                                        if (message != null) {
                                          successMessage.value = message;
                                        }
                                         context.push('/verify',extra: true);
                                      } catch (e) {
                                        errorMessage.value = e.toString();
                                      }
                                    }
                                  },
                            style: FilledButton.styleFrom(
                              backgroundColor: context.scheme.onBackground,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 48, vertical: 20),
                            ),
                            child: LoadingButtonTextWrapper(
                              loading: state.loading,
                              child: Text(
                                labels.submit,
                                style:
                                    TextStyle(color: context.scheme.onPrimary),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: "",
                              children: labels.backToLogin
                                  .split(labels.login)
                                  .map(
                                    (part) {
                                      if (part == labels.login) {
                                        return TextSpan(
                                          text: part,
                                          style: context.style.titleSmall!
                                              .copyWith(
                                            color: context.scheme.onBackground,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        );
                                      } else {
                                        return TextSpan(
                                          text: part,
                                          style: context.style.titleSmall!
                                              .copyWith(
                                            color: context.scheme.outline,
                                            fontWeight: FontWeight.normal,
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
                                        text: labels.login,
                                        style:
                                            context.style.titleSmall!.copyWith(
                                          color: context.scheme.onBackground,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            context.go('/register');
                                          },
                                      ),
                                    ],
                                  )
                                  .toList()
                                ..removeLast(),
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
      ),
    );
  }
}
