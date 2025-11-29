import 'package:json_annotation/json_annotation.dart';

part 'phone_auth_response.g.dart';

@JsonSerializable()
class PhoneAuthResponse {
  const PhoneAuthResponse({required this.message,this.hash});

  factory PhoneAuthResponse.fromJson(Map<String, dynamic> json) =>
      _$PhoneAuthResponseFromJson(json);

  final String message;
  final String? hash;
}
