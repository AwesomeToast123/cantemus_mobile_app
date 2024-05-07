import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/models/events/event_model.dart';

typedef Json = Map<String, dynamic>;

class EventApi {
  EventApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;

  Future<EventModel> createEvent({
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

    return await apiClient.dio.postUri(uri, data: {
      "jsonrpc": 2.0,
      "method": "auth.SignUp",
      "params": [
        {
          "event": {
            "title": title,
            "comment": comment,
            "image": image,
            "location": location,
            "qty": qty,
            "labels": labels,
            "tags": tags,
            "isActive": true,
            "isSendNotify": true,
          }
        }
      ],
      "id": 1
    }).then((response) {
      return EventModel.fromJson(response.data);
    });
  }
}
