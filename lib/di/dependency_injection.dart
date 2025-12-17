import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:github_mobile/core/services/dio_client.dart';

class DependencyInjection {
  final getIt = GetIt.instance;

  void configureDependencies(){
    getIt.registerLazySingleton<Dio>(()=> getIt<DioClient>().dio);
  }
}