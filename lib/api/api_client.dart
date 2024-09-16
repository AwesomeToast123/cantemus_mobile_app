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
            var jwtToken = sharedPreferences!.getString('jwt');
            var rtfToken = sharedPreferences!.get('rft');

            options.headers["content-type"] = "application/json; charset=utf-8";
            options.headers["Authorization"] = jwtToken.toString();
            options.headers["X-Token"] = rtfToken.toString();
            return handler.next(options);
          },
          onError: (error, handler) async {
            if (error.response?.statusCode == 401 ||
                error.response?.statusCode == 403) {
              await refreshToken();
              return handler.resolve(await _retry(error.requestOptions));
            }
            return handler.next(error);
          },
        ),
      );
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );

    return dio.request<dynamic>(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }

  Future<void> refreshToken() async {
    final Uri refreshUri = Uri.parse('http://54.37.227.143:4000/login');

    int idIncrement = IntegerFactoryId.getNextValue(idNumbers);
    var jwtToken = sharedPreferences?.getString('jwt');
    var rtfToken = sharedPreferences!.getString('rft');
    var uuid = sharedPreferences!.getString('uuid');

    final response = await dio.postUri(refreshUri,
        options: Options(headers: {
          "Content-Type": "application/json",
          "Authorization": jwtToken,
          "X-Token": rtfToken,
        }),
        data: {
          "jsonrpc": "2.0",
          "method": "auth.Refresh",
          "params": [
            {"uuid": uuid.toString()}
          ],
          "id": idIncrement,
        });
    return response.data["result"]["jwt"];
  }
}
