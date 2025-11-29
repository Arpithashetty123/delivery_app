import 'package:delivery/core/models/account.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_success_response.freezed.dart';
part 'auth_success_response.g.dart';

@freezed
class AuthSuccessResponse with _$AuthSuccessResponse {

  factory AuthSuccessResponse({
    required Account user,
    String? message,
   required String token,
    String? refreshToken,
    String? registeredSource,
    @Default(false)  bool isProfileExist,
    @Default(false)  bool isDetailsExists,
  }) = _AuthSuccessResponse;

  factory AuthSuccessResponse.fromJson(Map<String, dynamic> json) => _$AuthSuccessResponseFromJson(json);
}