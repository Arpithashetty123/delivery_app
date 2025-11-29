import 'dart:io';

import 'package:dio/dio.dart';

extension ExceptionExtension on Exception {
  dynamic get parse {
    if (this is SocketException) {
      return const SocketException(
        "No Internet Connection",
      );
    } else if (this is DioException) {
      return (this as DioException).message;
    } else {
      return toString();
    }
  }
}
