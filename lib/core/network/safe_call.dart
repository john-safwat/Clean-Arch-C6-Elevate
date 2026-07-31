import 'dart:async';
import 'dart:math';

import 'package:c6_elevate_clean_arch/core/network/api_results.dart';
import 'package:c6_elevate_clean_arch/core/network/app_error.dart';
import 'package:dio/dio.dart';

Future<ApiResults<T>> safeCall<T>(Future<ApiResults<T>> Function() call) async {
  try {
    return await call();
  } catch (e) {
    var error = errorParser(e as Exception);
    return Failure(errorParser(e).message, error);
  }
}

AppError errorParser(Exception exception) {
  // var localization = getIt<AppLocalization>();
  if (exception is DioException) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutAppError("Connection Timeout", exception);
      case DioExceptionType.badCertificate:
        return ForceLogin();
      case DioExceptionType.badResponse:
        var message = (exception.response as Map<String , dynamic>)["message"];
        return BadResponseError(message??"Something went wrong");
      case DioExceptionType.cancel:
        return IgnoreAppError();
      case DioExceptionType.connectionError:
        return IgnoreAppError();
      case DioExceptionType.unknown:
        return IgnoreAppError();
    }
  }
  return IgnoreAppError();
}
