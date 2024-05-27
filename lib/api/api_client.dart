import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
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
            options.headers["content-type"] = "application/json";
            options.headers["Authorization"] = '$jwtToken';
            options.headers["X-Token"] = "$rtfToken";

            /*
            var newToken = refreshTokenHttp(
                dataJwt: jwtToken.toString(), dataRft: rtfToken.toString());
            print(newToken);
             */

            return handler.next(options);
          },
          onError: (error, handler) async {
            if (error.response?.statusCode == 401) {
              sharedPreferences = await SharedPreferences.getInstance();
              var jwtToken = sharedPreferences!.get('jwt');
              var rtfToken = sharedPreferences!.get('rft');
              /*
              var newToken = refreshTokenHttp(
                  dataJwt: jwtToken.toString(), dataRft: rtfToken.toString());
              print(newToken);
               */

              return handler.resolve(await _retry(error.requestOptions));
            }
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
          "id": 1
        });
    var body = response.data['jwt'];
    return body;
  }

  Future<String> refreshTokenHttp(
      {required String dataJwt, required String dataRft}) async {
    final Uri refreshUri = Uri.parse('http://54.37.227.143:4000/login');

    final http.Response response = await http.post(
      refreshUri,
      headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": dataJwt,
        "x-token": dataRft,
      },
      body: jsonEncode({
        "jsonrpc": "2.0",
        "method": "auth.Refresh",
        "params": [{}],
        "id": 1
      }),
    );

    if (response.statusCode == 200) {
      print(response.body);
      return response.body;
    } else {
      print("Response failed");
      return response.body;
    }
  }
}
