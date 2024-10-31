import 'package:cantemus_mobile/api/api_client.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedApi {
  SharedApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<void> getSharedPost({required String items, required String users}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "files.Share",
      "params": [
        {
          "items": items,
          "users": users,
        },
      ],
      "id": idIncrement
    }).then((response) {});
  }

  Future<void> unShare({required String items, required String users}) async {
    final uri = baseUrl.replace(path: '${baseUrl.path}/rpc');
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    try {
      final Response response =
          await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
        "jsonrpc": "2.0",
        "method": "files.UnShare",
        "params": [
          {
            "items": items,
            "users": users,
          }
        ],
        "id": idIncrement,
      }).then((response) {
        return response.data;
      });
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> sharedToMe({required String items, required String users}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "files.SharedToMe",
      "params": [
        {
          "items": items,
          "users": users,
        },
      ],
      "id": idIncrement
    }).then((response) {});
  }
}
