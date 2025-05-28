import 'dart:convert';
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
    String fileName = file.path.split('/').last;
    String filePath = file.path;

    Map<String, dynamic> meta = {
      'container': null,
      'title': 'new upload file',
      'description': 'fike for test upload',
      'tags': ['new'],
    };

    var formData = FormData.fromMap({
       'file': await MultipartFile.fromFile(filePath, filename: fileName),
       'meta': jsonEncode(meta),
    });

    return await apiClient.dio
        .post(
      "http://54.37.227.143:4000/files/uploadm",
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
        sendTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    )
        .then((response) {
      if (response.statusCode == 200) {
        print(response);
        return true;
      } else {
        print(response);
        return false;
      }
    });
  }
}
