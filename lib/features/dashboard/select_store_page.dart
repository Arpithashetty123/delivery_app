import 'package:delivery/core/repositories/member_repository.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/components/async_widget.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/members/providers/members_provider.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SelectStorePage extends ConsumerWidget {
  const SelectStorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select store to continue'),
      ),
      body: AsyncWidget(
        value: ref.watch(membersProvider),
        data: (data) {
          return ListView(
            children: [
              ...data.where((e) => e.uid != null).map(
                    (e) => ListTile(
                      trailing: Icon(Icons.keyboard_arrow_right_rounded),
                      onTap: () {
                        ref.read(selectedProvider.notifier).state = e;
                        context.go('/');
                      },
                      title: Text(e.storeName ?? 'Unknown Store'),
                      subtitle: Text(e.roleName ?? 'Unknown Role'),
                    ),
                  ),
              const SizedBox(height: 16),
              if (data.where((e) => e.uid == null).isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(left: 16.0),
                  child: Text(
                    'Invites',
                    style: context.style.titleLarge,
                  ),
                ),
              ...data.where((e) => e.uid == null).map(
                    (e) => HookBuilder(builder: (context) {
                      final loading = useState(false);
                      return ListTile(
                        title: Text(e.storeName ?? 'Unknown Store'),
                        subtitle: Text(e.roleName ?? 'Unknown Role'),
                        trailing: FilledButton.tonal(
                          onPressed: loading.value
                              ? null
                              : () async {
                                  final uid = ref.read(sessionProvider
                                      .select((value) => value?.user.id));
                                  if (uid == null) {
                                    return;
                                  }
                                  loading.value = true;
                                  try {
                                    await ref
                                        .read(memberRepositoryProvider)
                                        .accept(e.id, uid);
                                    await ref.refresh(membersProvider.future);
                                  } catch (e) {
                                    context.error(e);
                                  }
                                  loading.value = false;
                                },
                          child: const Text('Accept'),
                        ),
                      );
                    }),
                  ),
            ],
          );
        },
      ),
    );
  }
}
