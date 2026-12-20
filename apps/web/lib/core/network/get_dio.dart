import 'package:dio/dio.dart';
import 'package:portfolio_web/core/config/env.dart';
import 'package:portfolio_web/core/network/is_localhost.dart';
import 'package:portfolio_web/core/network/local_mock_interceptor.dart';

Dio getDio({String? baseUrl}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl ?? Env.apiUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: const {'Accept': 'application/json'},
    ),
  );

  if (isLocalhost()) {
    dio.interceptors.add(const LocalMockInterceptor());
    dio.interceptors.add(LogInterceptor());
  }

  return dio;
}
