// ignore_for_file: unused_result

import 'dart:convert';

import 'package:delivery/core/api_config.dart';
import 'package:delivery/core/extensions.dart';
import 'package:delivery/core/models/auth_success_response.dart';
import 'package:delivery/core/models/message_response.dart';
import 'package:delivery/core/providers/cache_provider.dart';
import 'package:delivery/core/repositories/auth_repository.dart';
import 'package:delivery/features/auth/enums/social.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/providers/router_provider.dart';
import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../states/auth_state.dart';

part 'auth_notifier_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    return const AuthState(
      name: '',
      countryCode: '+91',
      phoneNumber: '',
      loading: false,
      email: '',
      password: '',
      obscurePassword: true,
      obscureConfirmPassword: true,
      otpSentAt: null,
      phoneMode: true,
      termsAccepted: false,
    );
  }

  final google = GoogleSignIn(
    clientId:
        "293352975012-f4117jn57vfndiou1eqg6b2v86brodhf.apps.googleusercontent.com",
    scopes: [
      'email',
      'openid',
    ],
  );

  bool get isLogin => ref
      .read(routerProvider)
      .routerDelegate
      .currentConfiguration
      .uri
      .path
      .startsWith('/login');

  bool get enabled =>
      (state.phoneMode
          ? state.phoneNumber.length == 10
          : state.email.isNotEmpty && state.password.isNotEmpty) &&
      (isLogin ? true : (state.termsAccepted));

  AuthRepository get _repository => ref.read(authRepositoryProvider);

  void termsAcceptedChanged(bool v) {
    state = state.copyWith(termsAccepted: v);
  }

  void toggleMode() {
    state = state.copyWith(phoneMode: !state.phoneMode);
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  void toggleConfirmPasswordVisibility() {
    state =
        state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword);
  }

  void phoneNumberChanged(String v) {
    state = state.copyWith(phoneNumber: v);
  }

  void countryCodeChanged(String v) {
    state = state.copyWith(countryCode: v);
  }

  void emailChanged(String v) {
    state = state.copyWith(email: v);
  }

  void nameChanged(String v) {
    state = state.copyWith(name: v);
  }

  void passwordChanged(String v) {
    state = state.copyWith(password: v);
  }

  void confirmPasswordChanged(String v) {
    state = state.copyWith(confirmPassword: v);
  }

  Future<String?> startPhoneAuth({bool isResendOTP = false}) async {
    try {
      state = state.copyWith(loading: true);
      final res = isResendOTP
          ? await _repository.phoneLogin(state.countryCode, state.phoneNumber)
          : await (isLogin
              ? _repository.phoneLogin(state.countryCode, state.phoneNumber)
              : _repository.phoneRegister(
                  state.countryCode, state.phoneNumber,state.name));

      state = state.copyWith(loading: false, otpSentAt: DateTime.now());

      return res.message;
    } on DioException catch (e) {
      state = state.copyWith(loading: false);
      return Future.error(e.parse);
    }
  }

  Future<String?> startEmailAuth() async {
    try {
      state = state.copyWith(loading: true);
      String? message;

      if (isLogin) {
        final res = await _repository.login(state.email, state.password);

        final data = res.data as Map<String, dynamic>;

        if (data['user'] != null) {
          final res = AuthSuccessResponse.fromJson(data);
          message = res.message;
          await handleAuthResponse(res);
        } else {
          state = state.copyWith(loading: false, otpSentAt: DateTime.now());
          message = MessageResponse.fromJson(data).message;
        }
      } else {
        final res = await _repository.register(
          state.email,
          state.password,
        );

        final data = res.data as Map<String, dynamic>;

        if (data['user'] != null) {
          final res = AuthSuccessResponse.fromJson(data);
          message = res.message;
          await handleAuthResponse(res);
        } else {
          state = state.copyWith(loading: false, otpSentAt: DateTime.now());
          message = MessageResponse.fromJson(data).message;

        }
      }
      state = state.copyWith(loading: false);
      return message;
    } on DioException catch (e) {
      state = state.copyWith(loading: false);
      return Future.error(e.parse);
    }
  }

  Future<String?> resendMail() async {
    try {
      state = state.copyWith(loading: true);
      String? message;
      final res = await _repository.resendEmail(
        state.email,
      );
      message = res.message;
      state = state.copyWith(loading: false);
      return message;
    } on DioException catch (e) {
      state = state.copyWith(loading: false);
      return Future.error(e.parse);
    }
  }

  Future<void> verifyEmail(String token) async {
    try {
      print('token: $token');
      final res = await _repository.verify(token);
      await handleAuthResponse(res);
    } on DioException catch (e) {
      return Future.error(e.parse);
    }
  }

  Future<String?> verifyOtp(String code) async {
    String? message;
    try {
      state = state.copyWith(loading: true);

      // final token =
      //     await ref.read(messagingProvider).getToken().catchError((e) => null);

      final res = await _repository.verifyOtp(
        countryCode: state.phoneMode ? state.countryCode : null,
        phone: state.phoneMode ? state.phoneNumber : null,
        email: state.phoneMode ? null : state.email,
        otp: code,
      );

      message = res.message;
      await handleAuthResponse(res);

      state = state.copyWith(loading: false);
      return message;
    } on Exception catch (e) {
      state = state.copyWith(loading: false);
      return Future.error(e.parse);
    }
  }


    Future<String?> resendOTP() async {
    try {
      String? message;
      if (state.phoneMode) {
        final res = await _repository.resendOtp(
          state.countryCode,
          state.phoneNumber,
        );
        message = res.message;
      } else {
        final res = await _repository.resendEmail(
          state.email,
        );
        message = res.message;
      }
      state = state.copyWith(otpSentAt: DateTime.now());
      return message;
    } on DioException catch (e) {
      return Future.error(e.parse);
    }
  }

  Future<void> handleAuthResponse(AuthSuccessResponse res) async {
    final cache = await ref.read(cacheProvider.future);
    await cache.setString(
        'session', jsonEncode(res.toJson()..remove('message')));
    ref.refresh(sessionProvider);
  }

  Future<String?> startSocialAuth(Social provider, String token,
      [bool loading = true]) async {
    if (loading) {
      state = state.copyWith(loading: true);
    }
    try {
      final res = await (isLogin
          ? _repository.socialLogin(provider.name, token)
          : _repository.socialRegister(provider.name, token));
      await handleAuthResponse(res);
      if (loading) {
        state = state.copyWith(loading: false);
      }
      return res.message;
    } on Exception catch (e) {
      if (loading) {
        state = state.copyWith(loading: false);
      }
      return Future.error(e.parse);
    }
  }

  // String? _generatedOtp;

  // Future<void> addPhoneNumber() async {
  //   try {
  //     state = state.copyWith(loading: true);

  //     state = state.copyWith(loading: false);x
  //   } on supabase.AuthException catch (e) {
  //     state = state.copyWith(loading: false);
  //     return Future.error(e.message);
  //   }
  // }

  Future<void> logout() async {
    state = state.copyWith(loading: true);
    final cache = await ref.read(cacheProvider.future);
    await cache.remove('session');
    print('logout');
    ref.refresh(sessionProvider);
    ref.read(routerProvider).refresh();
    state = state.copyWith(loading: false);
  }

  // Future<String?> startFacebookAuth() async {
  //   state = state.copyWith(loading: true);
  //   try {
  //     final LoginResult session = await FacebookAuth.instance.login(
  //       permissions: [
  //         'public_profile',
  //         'email',
  //       ],
  //     );
  //     if (session.status == LoginStatus.success &&
  //         session.accessToken != null) {
  //       final AccessToken accessToken = session.accessToken!;
  //       final message =
  //           await startSocialAuth(Social.facebook, accessToken.tokenString, false);
  //       state = state.copyWith(loading: false);
  //       return message;
  //     } else {
  //       throw 'Facebook login failed';
  //     }
  //   } catch (e) {
  //     state = state.copyWith(loading: false);
  //     return Future.error(e);
  //   }
  // }

  void updateFcmToken() async {
    // ref.read(profileRepositoryProvider).updateFcmToken();
  }

  Future<String?> forgotPassword() async {
    String? message;
    try {
      state = state.copyWith(loading: true);

      final res = await _repository.forgotPassword(
        state.email,
        redirectUrl: '${APIConfig.siteUrl}reset-password',
        //redirectUrl: 'http://localhost:58319/#/reset-password'
      );
      message = res.message;
      state = state.copyWith(loading: false);
      return message;
    } on Exception catch (e) {
      state = state.copyWith(loading: false);

      return Future.error(e.parse);
    }
  }

  Future<String?> resetPassword() async {
    String? message;
    try {
      state = state.copyWith(loading: true);

      final session = ref.read(sessionProvider);
      final accessToken = session?.token;
      final res = await _repository.resetPassword(
        password: state.password,
        resetToken: accessToken!,
      );
      message = res.message;
      state = state.copyWith(loading: false);
      return message;
    } on Exception catch (e) {
      state = state.copyWith(loading: false);

      return Future.error(e.parse);
    }
  }
}