import 'package:cantemus_mobile/api/api_client.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FolderCreateApi {
  FolderCreateApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<void> addFolder({required String uuid}) async
  {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    try {
      final response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": "2.0",
        "method": "files.FolderCreate",
        "params": [
          {"object": uuid}
        ],
        "id": idIncrement
      }).then((response) {});
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> removeFolder({required String items}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    final response = await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "files.FolderCreate",
      "params": [
        {
          "items": items,
        }
      ],
      "id": idIncrement,
    });
  }
}
