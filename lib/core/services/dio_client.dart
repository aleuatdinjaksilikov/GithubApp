import 'package:dio/dio.dart';
import 'package:github_mobile/core/services/auth_interceptor.dart';

class DioClient {
  late Dio dio = Dio();

  final _baseOptions = BaseOptions(
    baseUrl: 'https://api.github.com',
    headers: {
      'X-GitHub-Api-Version': '2022-11-28'
    },
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15)
  );

  DioClient() {
    dio = Dio(_baseOptions);
    dio.interceptors.add(AuthInterceptor());
  }
}