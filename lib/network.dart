import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.0.29:5012/api/',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  Future<Response> request({
    required String endpoint,
    required String method,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      Response response;

      if (method.toUpperCase() == 'GET') {
        response = await _dio.get(
          endpoint,
          queryParameters: queryParams,
        );
      } else if (method.toUpperCase() == 'POST') {
        response = await _dio.post(
          endpoint,
          data: data,
        );
      } else {
        throw Exception('HTTP method not supported: $method');
      }

      return response;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data ?? e.message,
      );
    }
  }
}
