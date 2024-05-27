import 'package:cantemus_mobile/api/api_client.dart';
import 'package:http/http.dart';
import 'package:dio/dio.dart';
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

  Future<void> addGuest() async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    try {
      final response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": 2.0,
        "method": "event.AddGuests",
        "params": [{}],
      });
      print('${response.data}');
    } catch (e) {
      print('Error: $e');
    }
  }
}
