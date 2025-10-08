import 'package:dio/dio.dart';

class ApiRepository {
  final Dio _dio;

  ApiRepository(this._dio);

  Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    return _dio.get(endpoint,
        queryParameters: query, options: Options(headers: headers));
  }

  Future<Response> post({
    required String endpoint,
    Object? data,
    Map<String, String>? headers,
  }) async {
    return _dio.post(endpoint, data: data, options: Options(headers: headers));
  }

  Future<Response> put({
    required String endpoint,
    Object? data,
    Map<String, String>? headers,
  }) async {
    return _dio.put(endpoint, data: data, options: Options(headers: headers));
  }

  Future<Response> delete({
    required String endpoint,
    Object? data,
    Map<String, String>? headers,
  }) async {
    return _dio.delete(endpoint,
        data: data, options: Options(headers: headers));
  }
}
