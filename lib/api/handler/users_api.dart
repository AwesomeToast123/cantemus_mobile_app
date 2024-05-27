import 'package:cantemus_mobile/api/api_client.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UsersApi {
  UsersApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  int idNumbers = 1;
  SharedPreferences? sharedPreferences;

  Future<Response> logOut() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    return await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "auth.SignIn",
      "params": [
        {
          "login": "",
          "pass": "",
        }
      ],
      "id": idIncrement
    });
  }

  Future<Response> profileUpdate({
    required String firstName,
    required String lastName,
    required String phone,
    required String voicePart,
    required String birthDate,
    required String address,
  }) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/login',
    );

    return await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "user.ProfileUpdate",
      "params": [
        {
          "first_name": firstName,
          "last_name": lastName,
          "phone": phone,
          "voice_part": voicePart,
          "address": address,
          "presentation": "presentation data",
          "birth_at": birthDate,
          "labels": ["1", "2"],
          "tags": ["tag1", "tag2"],
        }
      ],
      "id": idIncrement,
    }).then((response) {
      return response;
    });
  }
}
