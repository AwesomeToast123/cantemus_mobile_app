import 'package:cantemus_mobile/api/api_client.dart';

class ApiService {
  static final ApiService _apiService = ApiService._internal();

  factory ApiService() => _apiService;

  ApiService._internal();

  late final ApiClient _apiClient = ApiClient();

  late final Uri _baseUrl = Uri.parse(ApiClient.baseUrl);

//Handlers here
}
