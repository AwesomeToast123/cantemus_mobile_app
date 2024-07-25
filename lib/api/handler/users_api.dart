import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Json = Map<String, dynamic>;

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
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);
    sharedPreferences = await SharedPreferences.getInstance();
    var email = sharedPreferences?.getString('email');
    var password = sharedPreferences!.get('password');

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    return await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "auth.SignIn",
      "params": [
        {
          "login": email.toString(),
          "pass": password.toString(),
        }
      ],
      "id": idIncrement
    });
  }

  Future<void> profileUpdate({
    required String firstName,
    required String lastName,
    required String phone,
    required String voicePart,
    required String birthDate,
    required String comments,
    required String address,
    required int id,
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
          "labels": [],
          "tags": [],
        }
      ],
      "id": idIncrement,
    }).then((response) {
      return response;
    });
  }

  Future<ProfileExtractModel> profile({required String uuid}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "user.Profile",
      "params": [
        {
          "uuid": uuid,
        }
      ],
      "id": idIncrement,
    }).then((response) {
      var result = response.data['result'];
      return ProfileExtractModel.fromJson(result);
    });
  }
}
