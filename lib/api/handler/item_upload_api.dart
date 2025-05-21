import 'dart:io';

import 'package:cantemus_mobile/api/api_client.dart';
import 'package:dio/dio.dart';

class ItemUploadApi {
  ItemUploadApi({
    required this.apiClient,
    required this.baseUrl,
  });

  final ApiClient apiClient;
  final Uri baseUrl;
  int idNumbers = 1;

  Future<bool> uploadItem(File file, String name) async {
    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);
    var formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: name),
    });

    return await apiClient.dio
        .post(
         "http://54.37.227.143:4000/files/uploadm",
         data: formData,
        ).then((response) {
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    });
  }
}
