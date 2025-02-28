import 'package:cantemus_mobile/api/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ItemCreateApi {
  ItemCreateApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<void> itemCreate({
    required String type,
    required String name,
    required int color,
    required int bookletsQty,
    required String title,
    required List<String> lyrics,
    required String description,
    required String uuid,
    required List<String> tag,
    required List<String> label,
    required List<String> composer,
    required List<String> arranger,
  }) async {
    await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "items.Create",
      "params": [
        {
          "container": "container uuid",
          "profile": {
            "type": type,
            "uid": uuid,
            "name": name,
            "tags": tag,
            "labels": label,
            "description": description,
            "color": color,
            "title": title,
            "lyrics": lyrics,
            "composer": composer,
            "arranger": arranger,
            "bookletsQty": bookletsQty
          }
        }
      ],
      "id": 1
    });
  }

  Future<void> itemUpdate({
    required String type,
    required String name,
    required int color,
    required int bookletsQty,
    required String labels,
    required String title,
    required List<String> lyrics,
    required String description,
    required String uuid,
    required List<String> tag,
    required List<String> label,
    required List<String> composer,
    required List<String> arranger,
  }) async {
    await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "items.Update",
      "params": [
        {
          "profile": {
            "uid": uuid,
            "name": name,
            "tags": tag,
            "labels": labels,
            "description": description,
            "color": color,
            "title": title,
            "lyrics": lyrics,
            "composer": composer,
            "arranger": arranger,
            "bookletsQty": bookletsQty
          }
        }
      ],
      "id": 1
    });
  }

  Future<void> itemDelete() async {
    await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "items.Delete",
      "params": [
        {
          "item": "item uuid",
        }
      ],
      "id": 1
    });
  }
}
