import 'dart:convert';

import 'package:curl_logger_dio_interceptor/curl_logger_dio_interceptor.dart';
import 'package:delivery/core/api_config.dart';
import 'package:delivery/core/enums/logger.dart';
import 'package:delivery/core/models/auth_success_response.dart';
import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../repositories/auth_repository.dart';
import 'cache_provider.dart';

final dioProvider = Provider.autoDispose((ref) => Dio(
      BaseOptions(baseUrl: APIConfig.baseUrl),
    )..config(ref));

extension DioExtension on Dio {
  void config(Ref ref) {
    interceptors.add(CurlLoggerDioInterceptor(printOnSuccess: true));

    interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final session = ref.read(sessionProvider);
          final token = session?.token;
          if (token != null) {
            options.headers['Authorization'] = "JWT $token";
          }

          final userId = session?.user.id;
          if (userId != null) {
            options.headers['User-Id'] = userId;
          }

          final selected = ref.read(selectedProvider);

          if (selected != null) {
            options.headers['Store-Id'] = selected.storeId;
            options.headers['Partner-Id'] = selected.id;
          }

          options.headers['Content-Type'] = 'application/json';

          Logger.Yellow.log(
              '\n=================================[API CALLING STARTED]====================>>>>>>>>>>>>>>>\n');
          Logger.Magenta.log("API-ENDPOINT => ${options.uri.toString()}");
          Logger.Orange.log('\nHEADER =>');
          Logger.Orange.log(
              const JsonEncoder.withIndent('  ').convert(options.headers));

          if (options.data is FormData) {
            final formData = options.data as FormData;
            final formDataForm = formData.fields;
            final prettyForm = _prettyPrintFormData(formDataForm);
            Logger.White.log('\nREQUEST BODY =>');
            Logger.White.log(prettyForm);
          } else {
            Logger.White.log('\nREQUEST BODY =>');
            Logger.White.log(const JsonEncoder.withIndent('  ')
                .convert(jsonDecode(jsonEncode(options.data))));
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          Logger.Green.log(
              "\nRESPONSE STATUSCODE => ${response.statusCode.toString()}\n");
          Logger.Green.log('RESPONSE BODY =>');
          Logger.Green.log(const JsonEncoder.withIndent('  ')
              .convert(jsonDecode(jsonEncode(response.data))));
          // logSuccess(response.data.toString());
          Logger.Yellow.log(
              '\n<<<<<<<<<<<<<<<======================[API CALLING ENDED]===============================\n');

          return handler.next(response);
        },
        onError: (e, handler) async {
          final session = ref.read(sessionProvider);
          final refreshToken = session?.refreshToken;
          final token = session?.token;

          if (e.response?.statusCode == 401 &&
              e.requestOptions.headers['retry'] != "true" &&
              refreshToken != null) {
            final res = await ref
                .read(authRepositoryProvider)
                .refreshToken(refreshToken);

            final updated = AuthSuccessResponse(
              token: res.token,
              refreshToken: res.refreshToken,
              user: session!.user,
              message: '',
            );
            ref.read(cacheProvider.future).then((value) async {
              await value.setString("session", jsonEncode(updated.toJson()));
              ref.refresh(sessionProvider);
            });
            final result = await _retry(
              this,
              e.requestOptions.copyWith(
                headers: {
                  ...e.requestOptions.headers,
                  "Authorization": "JWT ${res.token}",
                  "retry": "true",
                },
              ),
            );
            handler.resolve(result);
          } else if (e.response?.statusCode == 401) {
            await ref.read(authNotifierProvider.notifier).logout();
          } else {
            // Safely extract the message
            String message;

            if (e.response?.data != null) {
              final data = e.response?.data;

              if (data is Map<String, dynamic>) {
                final rawMessage = data['message'];

                if (rawMessage is String) {
                  message = rawMessage;
                } else if (rawMessage is List &&
                    rawMessage.isNotEmpty &&
                    rawMessage.first is String) {
                  message = rawMessage.first;
                } else {
                  message = e.message ?? 'Unknown error';
                }
              } else if (data is String) {
                message = data;
              } else {
                message = e.message ?? e.error.toString();
              }
            } else {
              message = e.message ?? e.error.toString();
            }

            Logger.Red.log(message);
            Logger.Yellow.log(
                '\n<<<<<<<<<<<<<<<======================[API CALLING ENDED]===============================\n');
            return handler.reject(e.copyWith(message: message));
          }
        },
      ),
    );
  }
}

String _prettyPrintFormData(List<MapEntry<String, dynamic>> formData) {
  final formattedData = formData.map((entry) {
    final key = entry.key;
    final value = entry.value;
    return '$key: $value';
  }).toList();

  final prettyPrinted =
      const JsonEncoder.withIndent('  ').convert(formattedData);
  return prettyPrinted;
}

Future<Response<dynamic>> _retry(Dio dio, RequestOptions requestOptions) async {
  final options = Options(
    method: requestOptions.method,
    headers: requestOptions.headers,
  );
  return dio.request<dynamic>(
    requestOptions.path,
    data: requestOptions.data,
    queryParameters: requestOptions.queryParameters,
    options: options,
  );
}
