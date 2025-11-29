// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    required String name,
    required String phoneNumber,
    required String countryCode,
    required bool loading,
    required String email,
    required String password,
    required bool obscurePassword,
    DateTime? otpSentAt,
    required bool phoneMode,
    required bool termsAccepted,
     String? confirmPassword,
    required bool obscureConfirmPassword,
  }) = _AuthState;
}
