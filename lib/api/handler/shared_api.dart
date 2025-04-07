import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/shared/shared_extract_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Json = Map<String, dynamic>;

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
      }).then((response) {});
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<bool> shareItem ({required String items, required String users}) async  {
    final response = await apiClient.dio.post("http://54.37.227.143:4000/rpc",
        data: {
          "jsonrpc": "2.0",
          "method": "items.FolderShare",
          "params": [{
            "items": items,
            "users": users,
          }]
        });
    
    if(response.statusCode == 200){
      return true;
    } else {
      return false;
    }
  }

  Future<List<SharedExtractModel>> sharedToMe(
      {required int offset, required int count}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "items.FolderSharedToMe",
      "params": [
        {
          "page": {
            "offset": offset,
            "count": count,
          }
        },
      ],
      "id": idIncrement
    }).then((response) {
      return response.data["result"]["profile"].map<SharedExtractModel>(
          (dynamic data) => SharedExtractModel.fromJson(data as Json));
    });
  }
}
