import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:path_provider/path_provider.dart';

class ItemDownloadApi {

  ItemDownloadApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  int idNumbers = 1;

  Future<void> downloadFile(String url, String filename) async {
    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/$filename';
    const url = blankText;

    await apiClient.dio.download(
       url,
      filePath,
      onReceiveProgress: (received, total) {}
    );
  }
}