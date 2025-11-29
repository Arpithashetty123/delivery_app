// ignore_for_file: non_constant_identifier_names

import 'package:delivery/core/models/member.dart';
import 'package:delivery/core/providers/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:retrofit/retrofit.dart';

// final authRepositoryProvider = Provider(AuthRepository.new);

// class AuthRepository {
//   final Ref _ref;

//   AuthRepository(this._ref);

// }

part 'member_repository.g.dart';

final memberRepositoryProvider =
    Provider((ref) => MemberRepository(ref.read(dioProvider)));

@RestApi()
abstract class MemberRepository {
  factory MemberRepository(Dio dio) = _MemberRepository;

  @GET('/members')
  Future<List<Member>> list(
    @Query('uid') String uid,
  );

  @PATCH('/members/{id}')
  Future<void> accept(
    @Path() String id,
    @Field() String uid,
  );
}
