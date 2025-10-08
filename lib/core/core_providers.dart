import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_service/core/remote/endpoints.dart';
import 'package:home_service/core/remote/repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'core_providers.g.dart';

@riverpod
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 40),
    ),
  );

  // لو عايز تضيف Interceptors
  dio.interceptors.add(LogInterceptor(
    request: true,
    requestBody: true,
    responseBody: true,
  ));

  return dio;
}

@riverpod
ApiRepository apiRepository(Ref ref) {
  final dio = ref.read(dioProvider);
  return ApiRepository(dio);
}
