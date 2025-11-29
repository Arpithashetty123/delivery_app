// ignore_for_file: use_build_context_synchronously

import 'package:delivery/core/models/account.dart';
import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  static const route = "/account";
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = context.labels;
    final user = ref.read(sessionProvider)!.user;
    return Scaffold(
      appBar: AppBar(
        title: Text(labels.yourAccount),
      ),
      body: Center(
        child: Column(
          children: [
            const Spacer(),
            Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: context.scheme.secondary),
                  ),
                  padding: const EdgeInsets.all(2),
                  child: CircleAvatar(
                    radius: 38,
                    backgroundColor: context.scheme.secondaryContainer,
                    child: Text(
                      user.initial,
                      style: context.style.headlineMedium!.copyWith(
                        color: context.scheme.onSecondary.withOpacity(0.75),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user.name ?? '',
                  style: context.style.titleMedium,
                ),
                if (user.phone != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    "+91 ${user.phone}",
                    style: context.style.bodySmall,
                  ),
                ],
                if (user.email != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    user.email!,
                    style: context.style.bodySmall,
                  ),
                ]
              ],
            ),
            // const Spacer(),
            // Column(
            //   children: [
            //     ListTile(
            //       leading: const Icon(Icons.help_outline_rounded),
            //       title: Text(labels.help),
            //       trailing: const Icon(Icons.keyboard_arrow_right_rounded),
            //     ),
            //     ListTile(
            //       title: Text(labels.termsAndConditions),
            //       leading: const Icon(Icons.assignment_turned_in_outlined),
            //       trailing: const Icon(Icons.keyboard_arrow_right_rounded),
            //     ),
            //     ListTile(
            //       leading: const Icon(Icons.live_help_outlined),
            //       title: Text(labels.fAQs),
            //       trailing: const Icon(Icons.keyboard_arrow_right_rounded),
            //     ),
            //   ],
            // ),
            // const Spacer(flex: 4),
            const Spacer(),
            TextButton.icon(
              onPressed: () async {
                await ref.read(authNotifierProvider.notifier).logout();
                context.go('/');
              },
              label: Text(labels.logout),
              icon: const Icon(Icons.logout_rounded),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
