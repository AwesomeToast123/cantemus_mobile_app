import 'dart:async';
import 'package:cantemus_mobile/api/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreateFileApi {
  CreateFileApi({required this.apiClient, required this.baseUrl});

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<void> createFile() async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "files.Create",
      "params": [
        {
          "container": "uuid targetbcontainer",
          "profile": {},
        }
      ],
      "id": idIncrement
    }).then((response) {});
  }

  Future<void> deleteFile({required String uuid}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "files.Delete",
      "params": [
        {
          "object": "uuid object",
        }
      ],
      "id": idIncrement
    }).then((response) {});
  }

  Future<void> updateFile({required String profile}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);
    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "files.Update",
      "params": [
        {"profile": {}}
      ],
      "id": 1,
    }).then((response) {});
  }
}
