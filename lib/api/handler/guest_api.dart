import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/guest/guest_list_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Json = Map<String, dynamic>;

class GuestApi {
  GuestApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;

  Future<void> addGuest({required String uuid}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    try {
      final response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": 2.0,
        "method": "event.AddGuests",
        "params": [
          {
            "event": "event uuid",
            "list": [
              uuid,
            ]
          }
        ],
      });
      print('${response.data}');
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<List<GuestListModel>> showGuest(
      {required int offset, required int limit}) async {
    final queryParam = <String, dynamic>{};

    final uri = baseUrl.replace(
        queryParameters: queryParam, path: '${baseUrl.path}/rpc');

    return await apiClient.dio.getUri(uri).then((response) {
      return response.data;
    });
  }
}
