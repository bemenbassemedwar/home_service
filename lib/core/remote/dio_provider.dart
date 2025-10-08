import 'package:dio/dio.dart';
import 'package:home_service/core/remote/endpoints.dart';

class DioProvider {
  static late Dio _dio;

  static init() {
    _dio = Dio(BaseOptions(
        baseUrl: AppEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 40)));
  }

  static Future<Response> get(
      {required String endpoint,
      Map<String, dynamic>? data,
      Map<String, dynamic>? headers}) async {
    return await _dio.get(endpoint,
        data: data, options: Options(headers: headers));
  }

  static Future<Response> post(
      {required String endpoint,
      Object? data,
      Map<String, String>? headers}) async {
    return await _dio.post(endpoint,
        data: data, options: Options(headers: headers));
  }

  static Future<Response> put(
      {required String endpoint,
      Object? data,
      Map<String, String>? headers}) async {
    return await _dio.put(endpoint,
        data: data, options: Options(headers: headers));
  }

  static Future<Response> delete(
      {required String endpoint,
      Object? data,
      Map<String, String>? headers}) async {
    return await _dio.delete(endpoint,
        data: data, options: Options(headers: headers));
  }
}
