import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

typedef Json = Map<String, dynamic>;

class EventApi {
  EventApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;

  Future<void> createEvent({
    required String title,
    required String comment,
    required String image,
    required String location,
    required int qty,
    required List<String> labels,
    required List<String> tags,
    required int color,
  }) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    sharedPreferences = await SharedPreferences.getInstance();
    var jwtToken = sharedPreferences?.getString('jwt');
    var rtfToken = sharedPreferences!.get('rft');

    try {
      final Response response = await apiClient.dio.postUri(uri,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization": jwtToken.toString(),
            "X-Token": rtfToken.toString(),
            "Connection": "keep-alive",
          }),
          data: {
            "jsonrpc": 2.0,
            "method": "event.Create",
            "params": [
              {
                "event": {
                  "title": title.toString(),
                  "comment": comment.toString(),
                  "image": image.toString(),
                  "location": location.toString(),
                  "qty": 3,
                  "labels": "labels",
                  "tags": "tags",
                  "isActive": true,
                  "isSendNotify": true,
                }
              }
            ],
            "id": 1,
          });
      print('${response.data['result']['event']['id']}');
    } catch (e) {
      print('Error: $e');
    }
    print("Reached Here");
  }

  Future<void> eventInviteEmail(
      {required String eventId, required String users}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    try {
      final Response response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": 2.0,
        "method": "event.Invite",
        "params": [
          {
            "event": "",
            "users": [],
          }
        ],
        "id": 1,
      });
      print('${response.data}');
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> deleteEvent({required String eventId}) async {
    final uri = baseUrl.replace(
      path: '${baseUrl.path}/rpc',
    );

    try {
      final Response response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": 2.0,
        "method": "event.Delete",
        "params": [
          {
            "event": "",
          }
        ],
        "id": 1,
      });
      print('${response.data}');
    } catch (e) {
      print('Error: $e');
    }
  }
}
