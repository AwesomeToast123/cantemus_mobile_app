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
      return true;
    } else if (response.statusCode == 401) {
      refreshToken(data: body['result']['jwt']);
      return false;
    } else {
      return false;
    }
  }

  Future<ChangePasswordModel> changePassword({required String password}) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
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

  Future<void> refreshToken({required data}) async {
    var jwtToken = sharedPreferences!.getString('jwt');
    var rtfToken = sharedPreferences!.getString('rft');

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    return await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "auth.Refresh",
      "Authorization": jwtToken,
      "X-token": rtfToken,
      "params": [{}],
      "id": 1,
    }).then((response) {
      print("Refresh success");
    });
  }
}
