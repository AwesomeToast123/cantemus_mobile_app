import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/authentication/change_password_model.dart';
import 'package:cantemus_mobile/api/models/authentication/signup_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Json = Map<String, dynamic>;

class AuthenticationApi {
  AuthenticationApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<SignUpModel> signUp(
      {required String email, required String password}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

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
        "id": idIncrement
      },
    ).then((response) {
      if (response.statusCode == 200) {
        return SignUpModel.fromJson(response.data);
      } else if (response.statusCode == 401) {
        return SignUpModel.fromJson(response.data);
      } else {
        return SignUpModel.fromJson(response.data);
      }
    });
  }

  Future<bool> signIn({required String email, required String password}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final response = await apiClient.dio.postUri(
      uri,
      data: {
        "jsonrpc": 2.0,
        "method": "auth.SignIn",
        "params": [
          {
            "email": email,
            "pass": password,
          }
        ],
        "id": idIncrement,
      },
    );
    var body = response.data;
    if (body['error'] == null) {
      await sharedPreferences.setString('jwt', body['result']['jwt']);
      await sharedPreferences.setString('rft', body['result']['rft']);
      await sharedPreferences.setString(
          'email', body['result']['user']['email']);
      await sharedPreferences.setString('uuid', body['result']['uuid']);
      await sharedPreferences.setString('password', password);
      return true;
    } else {
      return false;
    }
  }

  Future<ChangePasswordModel> changePassword({
    required String email,
    required String password,
  }) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    return await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "auth.ChangePassword",
      "params": [
        {
          "pass": password.toString(),
        }
      ],
      "id": idIncrement
    }).then((response) {
      return ChangePasswordModel.fromJson(response.data);
    });
  }
}
