import 'package:dio/dio.dart';
import 'package:github_mobile/core/services/auth_interceptor.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    final baseOptions = BaseOptions(
      baseUrl: 'https://api.github.com',
      headers: {'X-GitHub-Api-Version': '2022-11-28'},
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    );

    dio = Dio(baseOptions);
    dio.interceptors.add(AuthInterceptor());
  }
}
