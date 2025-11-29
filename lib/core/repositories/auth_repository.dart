// ignore_for_file: non_constant_identifier_names

import 'package:delivery/core/models/auth_success_response.dart';
import 'package:delivery/core/models/message_response.dart';
import 'package:delivery/core/models/phone_auth_response.dart';
import 'package:delivery/core/providers/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:retrofit/retrofit.dart';

import '../models/auth_refresh_token_success_response.dart';

// final authRepositoryProvider = Provider(AuthRepository.new);

// class AuthRepository {
//   final Ref _ref;

//   AuthRepository(this._ref);

// }

part 'auth_repository.g.dart';

final authRepositoryProvider =
    Provider((ref) => AuthRepository(ref.read(dioProvider)));

@RestApi()
abstract class AuthRepository {
  factory AuthRepository(Dio dio) = _AuthRepository;

  @POST('/auth/phone-login')
  Future<PhoneAuthResponse> phoneLogin(
    @Field() String countryCode,
    @Field() String phone,
  );

  @POST('/auth/phone-register')
  Future<PhoneAuthResponse> phoneRegister(
    @Field() String countryCode,
    @Field() String phone,
    @Field() String name,
  );

  @POST('/auth/verify-otp')
  Future<AuthSuccessResponse> verifyOtp({
    @Field()  String? countryCode,
    @Field()  String? phone,
    @Field() String? email,
    @Field() required String otp,
  });

  @POST('/auth/register')
  Future<HttpResponse> register(
    @Field() String email,
    @Field() String password);

  @POST('/auth/login')
  Future<HttpResponse> login(
    @Field() String email,
    @Field() String password,
  );

  @GET('/auth/verify/{token}')
  Future<AuthSuccessResponse> verify(
    @Path('token') String token,
  );

  @POST('/auth/social-register')
  Future<AuthSuccessResponse> socialRegister(
    @Field() String provider,
    @Field() String access_token,
  );

  @POST('/auth/social-login')
  Future<AuthSuccessResponse> socialLogin(
    @Field() String provider,
    @Field() String access_token,
  );

  @GET('/auth/refresh-token/{token}')
  Future<AuthRefreshTokenSuccessResponse> refreshToken(
    @Path('token') String token,
  );

  @POST('/auth/resend-email')
  Future<MessageResponse> resendEmail(@Field() String email);

  @POST('/auth/resend-otp')
  Future<PhoneAuthResponse> resendOtp(
    @Field() String countryCode,
    @Field() String phone,
  );

  @POST('/auth/forgot-password')
  Future<MessageResponse> forgotPassword(@Field() String email,
      {@Field() required String redirectUrl});

  @POST('/auth/reset-password')
  Future<MessageResponse> resetPassword(
      {@Field() required String password, @Field() required String resetToken});


  @POST('/auth/personal-details')
  Future<MessageResponse> updatePersonalDetails({
    @Field() String? email,
    @Field() String? phone,
    @Field() String? countryCode,
    @Field() required String name,
    @Field() required String source,

  });


 
}