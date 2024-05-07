import 'package:dio/dio.dart';

class ApiClient {
  late Dio dio;

  static const String baseUrl = "http://54.37.227.143:4000";

  ApiClient() {
    dio = Dio()
      ..options.baseUrl = baseUrl
      ..interceptors.add(
        QueuedInterceptorsWrapper(
          onRequest: (options, handler) => handler.next(options),
          onError: (error, handler) => handler.reject(error),
        ),
      );
  }
}
