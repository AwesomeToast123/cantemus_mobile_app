import 'package:cantemus_mobile/api/api_client.dart';

class EventApiInvite {
  EventApiInvite({
    required this.apiClient,
    required this.baseUri,
  });

  final ApiClient apiClient;
  final Uri baseUri;

  Future<void> eventInvite(
      {required String eventUuid, required String users}) async {
    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "event.Invite",
      "params": [
        {
          "event": eventUuid,
          "users": users,
        }
      ]
    }).then((response) {
      print("Success");
    });
  }

  Future<void> eventInviteByEmail(
      {required String eventUuid, required String email}) async {
    return await apiClient.dio.post("http://54.37.227.143:4000/rpc", data: {
      "jsonrpc": "2.0",
      "method": "event.Invite",
      "params": [
        {
          "event": eventUuid,
          "users": email,
        }
      ]
    }).then((response) {
      print("Success");
    });
  }
}
