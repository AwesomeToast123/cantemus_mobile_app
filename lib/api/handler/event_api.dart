import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Json = Map<String, dynamic>;

class EventApi {
  EventApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  Future<void> createEvent({
    required String title,
    required String comment,
    required String image,
    required String location,
    required List<String> labels,
    required List<String> tags,
    required String date,
    required int qty,
    required int color,
  }) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": 2.0,
      "method": "event.Create",
      "params": [
        {
          "event": {
            "title": title.toString(),
            "comment": comment.toString(),
            "image": image.toString(),
            "location": location.toString(),
            "qty": qty,
            "color": color,
            "labels": labels,
            "tags": tags,
            "isActive": true,
            "isSendNotify": true,
          }
        }
      ],
      "id": idIncrement,
    }).then((response) {
      if (response.statusCode == 200) {
        print("Success");
        print(response);
      } else {
        print("Failed");
      }
    });
  }

  Future<void> eventInviteEmail(
      {required String eventId, required String users}) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": 2.0,
      "method": "event.Events",
      "params": [
        {
          "page": {
            "offset": 0,
            "count": 10,
          },
          "filter": "",
        }
      ],
      "id": idIncrement,
    }).then((response) {
      if (response.statusCode == 200) {
        print("Success");
        print(response);
      } else {
        print("Failed");
      }
    });
  }

  Future<List<EventExtractModel>> getEventPost(
      {required int offset, required int limit}) async {
    final queryParam = <String, dynamic>{};

    queryParam['limit'] = limit;
    queryParam['offset'] = offset;

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": 2.0,
      "method": "event.Events",
      "params": [
        {
          "page": {
            "offset": offset,
            "count": limit,
          },
        }
      ],
      "id": idIncrement,
    }).then((response) {
      return response.data["result"]["events"]
          .map<EventExtractModel>(
              (dynamic data) => EventExtractModel.fromJson(data as Json))
          .toList();
    });
  }

  Future<void> deleteEvent({required String eventId}) async {
    final uri = baseUrl.replace(path: '${baseUrl.path}/rpc');

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    try {
      final Response response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": 2.0,
        "method": "event.Delete",
        "params": [
          {
            "event": eventId,
          }
        ],
        "id": idIncrement,
      });
      print('${response.data}');
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> updateEvent({
    required String eventId,
    required String title,
    required String comment,
    required String date,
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

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    try {
      final Response response = await apiClient.dio.postUri(uri, data: {
        "jsonrpc": 2.0,
        "method": "event.Delete",
        "params": [
          {
            "event": eventId,
            "item": {
              "title": title,
              "comment": comment,
              "image": image,
              "location": location,
              "qty": qty,
              "beginAt": date,
              "isActive": true,
              "isSendNotify": true,
              "keepAlive": true,
            }
          }
        ],
        "id": idIncrement,
      });
      print('${response.data}');
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> searchByEvent(
    String email,
    String code,
  ) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);
    
    try {
      final Response response =
          await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
        "jsonrpc": "2.0",
        "method": "event.SearchBy",
        "params": [
          {
            "email": email,
            "code": code,
          }
        ],
        "id": idIncrement
      });
    } catch (e) {
      print('Error: $e');
    }
  }
}
