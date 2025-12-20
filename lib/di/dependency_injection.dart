import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:github_mobile/core/services/dio_client.dart';

import '../features/login/data/remote/impl/login_service_impl.dart';
import '../features/login/data/remote/login_service.dart';

class DependencyInjection {
  final getIt = GetIt.instance;
  final secureStorage = FlutterSecureStorage();


  void configureDependencies(){
    getIt.registerSingleton<DioClient>(DioClient());

    getIt.registerLazySingleton<Dio>(()=> getIt<DioClient>().dio);

    getIt.registerLazySingleton<LoginService>(()=> LoginServiceImpl(getIt<Dio>()));

    getIt.registerLazySingleton<FlutterSecureStorage>(()=>FlutterSecureStorage());
  }
}