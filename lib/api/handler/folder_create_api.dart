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

  Future<void> addFolder({
    required String uuid,
    required String name,
    required String description,
    required String title,
    required List<String> tag,
    required List<String> label,
    required List<String> composer,
    required List<String> arranger,
    required List<String> lyrics,
    required int color,
    required int bookletsQty,
  }) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    try {
      await apiClient.dio.postUri(uri, data: {
        "jsonrpc": "2.0",
        "method": "items.FolderCreate",
        "params": [
          {
            "object": uuid,
            "profile": {
              "name": name,
              "tags": tag,
              "labels": label,
              "description": description,
              "color": color,
              "title": title,
              "lyrics": lyrics,
              "composer": composer,
              "arranger": arranger,
              "bookletsQty": bookletsQty,
            }
          }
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

    await apiClient.dio.postUri(uri, data: {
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

  Future<void> shareFolder({required String uuid, required List<String> users}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "items.FolderShare",
      "params": [
        {
          "folder": uuid,
          "users": users,
        }
      ],
      "id": idIncrement,
    });
  }


  Future<void> unShareFolder({required String code}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    await apiClient.dio.postUri(uri, data: {
      "jsonrpc": "2.0",
      "method": "items.ConfirmFolderRemove",
      "params": [{
        "code": code
      }],
      "id": idIncrement
    });
  }
}
