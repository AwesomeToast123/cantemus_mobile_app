import 'package:cantemus_mobile/api/api_client.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteApi {
  FavoriteApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<void> getFavoritePost(
      {required int offset, required int limit}) async {
    final queryParam = <String, dynamic>{};

    queryParam['limit'] = limit;
    queryParam['offset'] = offset;

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);
    
    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "items.FavoriteList",
      "params": [
        {
          "page": {
            "offset": offset,
            "count": limit,
          }
        },
      ],
      "id": idIncrement
    }).then((response) {});
  }

  Future<void> deleteFavorite({required String items}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    try {
      await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
        "jsonrpc": "2.0",
        "method": "items.FavoriteRemove",
        "params": [
          {
            "items": [],
          }
        ],
        "id": idIncrement,
      }).then((response) {});
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> addFavorite() async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    try {
      await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
        "jsonrpc": "2.0",
        "method": "items.FavoriteAdd",
        "params": [
          {
            "items": [],
          }
        ],
        "id": idIncrement,
      }).then((response) {});
    } catch (e) {
      print('Error: $e');
    }
  }
}
