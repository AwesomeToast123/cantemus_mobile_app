import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Json = Map<String, dynamic>;

class ItemCreateApi {
  ItemCreateApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<bool> itemCreate({
    required int type,
    required String name,
    required int color,
    required int bookletsQty,
    required String title,
    required List<String> lyrics,
    required String description,
    required List<String> tag,
    required List<String> label,
    required List<String> composer,
    required List<String> arranger,
  }) async {

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final response = await apiClient.dio.post(
      "http://54.37.227.143:4000/rpc",
      data: {
        "jsonrpc": "2.0",
        "method": "items.Create",
        "params": [
          {
            "container":"Binted",
            "profile": {
              "type": type,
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
      },
    );
    
    if(response.statusCode == 200){
      return true;
    } else {
      return false;
    }
  }

  Future<List<FileExtractModel>> getItem(
      {required int offset, required int limit}) async {
    final queryParam = <String, dynamic>{};

    queryParam['limit'] = limit;
    queryParam['offset'] = offset;

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": 2.0,
      "method": "items.Read",
      "params": [
        {
          "page":{
            // offset
            "offset": 0,
            // count records for display
            "count":10
          }
        }
      ],
      "id": idIncrement,
    }).then((response) {
      return response.data["result"]["items"]
          .map<FileExtractModel>(
              (dynamic data) => FileExtractModel.fromJson(data as Json))
          .toList();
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

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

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
      "id": idIncrement
    });
  }

  Future<void> itemDelete(String itemUuid) async {

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "items.Delete",
      "params": [
        {
          "item": itemUuid,
        }
      ],
      "id": idIncrement,
    });
  }
}
