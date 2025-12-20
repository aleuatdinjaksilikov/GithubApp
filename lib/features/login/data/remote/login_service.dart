
import 'package:github_mobile/features/login/data/models/login_response_data.dart';


abstract class LoginService {
  Future<LoginResponseData> login(String clientId,String clientSecret,String code);
}