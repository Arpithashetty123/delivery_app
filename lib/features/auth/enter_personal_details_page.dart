// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:delivery/core/providers/cache_provider.dart';
import 'package:delivery/core/repositories/auth_repository.dart';
import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/components/bottom_button_wrapper.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/components/phone_field.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:delivery/utils/validators.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class EnterPersonalDetailsPage extends HookConsumerWidget {
  const EnterPersonalDetailsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useRef(GlobalKey<FormState>());

    final session = ref.read(sessionProvider)!;

    final labels = context.labels;

    final loading = useState(false);

    final name = useState(session.user.name ?? '');
    final email = useState(session.user.email?.crim);
    final phone = useState(session.user.phone ?? '');
    final countryCode = useState(session.user.countryCode ?? '+91');

    return Scaffold(
      backgroundColor: context.scheme.surface,
      appBar: AppBar(
        centerTitle: false,
        leading: BackButton(
          onPressed: () async {
            await ref.read(authNotifierProvider.notifier).logout();
          },
        ),
      ),
      bottomNavigationBar: BottomButtonWrapper(
        child: FilledButton(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.all(20),
          ),
          onPressed: loading.value
              ? null
              : () async {
                  if (formKey.value.currentState!.validate()) {
                    try {
                      final repo = ref.read(authRepositoryProvider);

                      loading.value = true;

                      final cache = await ref.read(cacheProvider.future);

                      await repo.updatePersonalDetails(
                        source: 'delivery',
                        name: name.value,
                        email: email.value,
                        phone: phone.value,
                        countryCode: countryCode.value,
                      );
                      await cache.setString(
                        'session',
                        jsonEncode(
                          session.copyWith(
                            user: session.user.copyWith(
                              name: name.value,
                              email: email.value,
                              countryCode: countryCode.value,
                              phone: phone.value,
                            ),
                            isProfileExist: true,
                          ),
                        ),
                      );
                      ref.refresh(sessionProvider);
                      if (session.isDetailsExists) {
                        context.go('/');
                      } else {
                        context.message("Personal details saved successfully");
                        context.go('/enter-business-details');
                      }
                    } on DioException catch (e) {
                      loading.value = false;

                      context.error(e.message ?? 'Something went wrong');
                    }
                  }
                },
          child: LoadingButtonTextWrapper(
            loading: loading.value,
            child: Text(labels.continueto),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey.value,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 48),
                Text(
                  'Enter Personal Details',
                  style: context.style.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'Full Name',
                  style: context.style.titleSmall,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  enabled: !loading.value,
                  initialValue: name.value,
                  onChanged: (value) {
                    name.value = value;
                  },
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintText: 'Enter full name',
                    filled: false,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onFieldSubmitted: (value) {
                    FocusScope.of(context).nextFocus();
                  },
                  onTapOutside: (v) {
                    FocusScope.of(context).unfocus();
                  },
                  validator: Validators.required,
                ),
                if (session.registeredSource != 'email') ...[
                  const SizedBox(height: 24),
                  Text(
                    'Email',
                    style: context.style.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    enabled: !loading.value,
                    initialValue: email.value,
                    onChanged: (value) {
                      email.value = value;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'Enter email',
                      filled: false,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).nextFocus();
                    },
                    onTapOutside: (v) {
                      FocusScope.of(context).unfocus();
                    },
                    validator: Validators.email,
                  ),
                ],
                if (session.registeredSource != 'phone') ...[
                  const SizedBox(height: 24),
                  Text(
                    'Number',
                    style: context.style.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  PhoneField(
                    hintText: 'Enter number',
                    enabled: !loading.value,
                    initialPhone: phone.value,
                    initialCountryCode: countryCode.value,
                    onPhoneChanged: (value) => phone.value = value,
                    onCountryCodeChanged: (value) => countryCode.value = value,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
