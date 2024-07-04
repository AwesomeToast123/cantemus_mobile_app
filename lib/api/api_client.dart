import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

//increment id
class IntegerFactoryId {
  static int _currentValueId = 0;

  static int getNextValue(int idNumbers) {
    _currentValueId++;
    return _currentValueId;
  }
}

class ApiClient {
  late Dio dio;
  String? accessToken;
  SharedPreferences? sharedPreferences;
  int idNumbers = 1;

  static const String baseUrl = "http://54.37.227.143:4000";

  ApiClient() {
    dio = Dio()
      ..options.baseUrl = baseUrl
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            sharedPreferences = await SharedPreferences.getInstance();
            var jwtToken = sharedPreferences?.getString('jwt');
            var rtfToken = sharedPreferences!.get('rft');

            options.headers["content-type"] = "application/json; charset=utf-8";
            options.headers["Authorization"] = jwtToken.toString();
            options.headers["X-Token"] = rtfToken.toString();
            return handler.next(options);
          },
          onError: (error, handler) async {
            if (error.response?.statusCode == 401) {
              sharedPreferences = await SharedPreferences.getInstance();
              var jwtToken = sharedPreferences!.get('jwt');
              var rtfToken = sharedPreferences!.get('rft');

              var newToken = await refreshToken(
                dataJwt: jwtToken.toString(),
                dataRft: rtfToken.toString(),
              );

              error.requestOptions.headers['Authorization'] =
                  newToken.toString();
              return handler.resolve(await dio.fetch(error.requestOptions));
            }
            return handler.next(error);
          },
        ),
      );
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options =
        Options(method: requestOptions.method, headers: requestOptions.headers);

    return dio.request<dynamic>(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }

  Future<dynamic> refreshToken(
      {required String dataJwt, required String dataRft}) async {
    final Uri refreshUri = Uri.parse('http://54.37.227.143:4000/login');

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);

    final response = await dio.postUri(refreshUri,
        options: Options(headers: {
          "Content-Type": "application/json",
          "Authorization": dataJwt,
          "X-Token": dataRft,
        }),
        data: {
          "jsonrpc": "2.0",
          "method": "auth.Refresh",
          "params": [{}],
          "id": idIncrement,
        });
    return response.data["result"];
  }
}
