import 'package:dio/dio.dart' as dio;
import 'package:portfolio_web/core/network/http_client_exception.dart';
import 'package:portfolio_web/core/network/response.dart';

class HttpClient {
  final dio.Dio _dio;

  const HttpClient(this._dio);

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    dio.Options? options,
    dio.CancelToken? cancelToken,
  }) async {
    try {
      final result = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return Response<T>(
        data: result.data,
        statusCode: result.statusCode,
        headers: result.headers.map,
      );
    } on dio.DioException catch (e) {
      throw HttpClientException(
        message: _extractErrorMessage(e),
        statusCode: e.response?.statusCode,
        cause: e,
      );
    }
  }

  String _extractErrorMessage(dio.DioException exception) {
    final data = exception.response?.data;
    if (data is Map) {
      final error = data['error'];
      if (error is String && error.isNotEmpty) {
        return error;
      }
    }
    return exception.message ?? 'Unexpected network error';
  }
}
