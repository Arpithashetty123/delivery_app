import 'package:json_annotation/json_annotation.dart';

part 'auth_refresh_token_success_response.g.dart';

@JsonSerializable()
class AuthRefreshTokenSuccessResponse {
  const AuthRefreshTokenSuccessResponse({
  
    required this.token,
    this.refreshToken
    
  });

  factory AuthRefreshTokenSuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthRefreshTokenSuccessResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthRefreshTokenSuccessResponseToJson(this);

final String token;
final String? refreshToken;
}
