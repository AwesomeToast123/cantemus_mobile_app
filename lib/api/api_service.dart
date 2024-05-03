import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/handler/authentication_api.dart';

class ApiService {
  static final ApiService _apiService = ApiService._internal();

  factory ApiService() => _apiService;

  ApiService._internal();

  late final ApiClient _apiClient = ApiClient();

  late final Uri _baseUrl = Uri.parse(ApiClient.baseUrl);

  //Handlers
  AuthenticationApi? _authenticationApi;

  AuthenticationApi get authenticationApi =>
      _authenticationApi ??= AuthenticationApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );
}
