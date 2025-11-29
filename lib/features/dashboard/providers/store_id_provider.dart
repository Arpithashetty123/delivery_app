import 'package:delivery/core/models/member.dart';
import 'package:delivery/features/members/providers/members_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final selectedProvider = StateProvider<Member?>(
  (ref) {
    final data = ref.watch(membersProvider).asData?.value ?? [];
    final members = data.where((e)=> e.uid != null);
    if (members.length == 1 && !data.any((e)=> e.uid == null)) {
      return members.first;
    } else {
      return null;
    }
  },
);
