import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/authentication/change_password_model.dart';
import 'package:cantemus_mobile/api/models/authentication/signin_model.dart';
import 'package:cantemus_mobile/api/models/authentication/signup_model.dart';

typedef Json = Map<String, dynamic>;

class AuthenticationApi {
  AuthenticationApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;

  Future<SignUpModel> signUp(
      {required String email, required String password}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    return await apiClient.dio.postUri(
      uri,
      data: {
        "jsonrpc": 2.0,
        "method": "auth.SignUp",
        "params": [
          {
            "email": email,
            "pass": password,
          }
        ],
        "id": 1
      },
    ).then((response) {
      return SignUpModel.fromJson(response.data);
    });
  }

  Future<SignInModel> signIn(
      {required String email, required String password}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    return await apiClient.dio.postUri(
      uri,
      data: {
        "jsonrpc": 2.0,
        "method": "auth.SignIn",
        "params": [
          {
            "email": email.toString(),
            "pass": password.toString(),
          }
        ],
        "id": 1
      },
    ).then((response) {
      var body = response.data;
      return SignInModel.fromJson(body['jwt']);
    });
  }

  Future<ChangePasswordModel> changePassword({required String password}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    return await apiClient.dio.putUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "auth.ChangePassword",
      "params": [
        {
          "pass": password.toString(),
        }
      ],
      "id": 1
    }).then((response) {
      return ChangePasswordModel.fromJson(response.data);
    });
  }
}
