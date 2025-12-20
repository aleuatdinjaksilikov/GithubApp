import 'package:dio/dio.dart';
import 'package:github_mobile/features/login/data/models/login_response_data.dart';
import 'package:github_mobile/features/login/data/remote/login_service.dart';

class LoginServiceImpl implements LoginService {
  final Dio _dio;

  LoginServiceImpl(this._dio);

  @override
  Future<LoginResponseData> login(
    String clientId,
    String clientSecret,
    String code,
  ) async {
    try {
      final response = await _dio.post(
        'https://github.com/login/oauth/access_token',
        data: {
          'client_id': clientId,
          'client_secret': clientSecret,
          'code': code,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );

      return LoginResponseData.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception('Failed to login: ${e.message}');
    } catch (e) {
      throw Exception("Ошибка при логине : $e");
    }
  }
}
