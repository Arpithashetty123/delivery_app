
import 'package:delivery/core/models/member.dart';
import 'package:delivery/core/repositories/member_repository.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'members_provider.g.dart';

@Riverpod(keepAlive: true)
FutureOr<List<Member>> members(MembersRef ref) {
  final uid = ref.watch(sessionProvider.select((value) => value?.user.id));
  if( uid == null){
    return [];
  }
  return ref.read(memberRepositoryProvider).list(uid);
}