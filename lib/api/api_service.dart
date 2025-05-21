import 'package:cantemus_mobile/api/api_client.dart';
import 'package:cantemus_mobile/api/handler/authentication_api.dart';
import 'package:cantemus_mobile/api/handler/event_api.dart';
import 'package:cantemus_mobile/api/handler/event_api_invite.dart';
import 'package:cantemus_mobile/api/handler/guest_api.dart';
import 'package:cantemus_mobile/api/handler/item_create_api.dart';
import 'package:cantemus_mobile/api/handler/item_upload_api.dart';
import 'package:cantemus_mobile/api/handler/shared_api.dart';
import 'package:cantemus_mobile/api/handler/users_api.dart';

import 'handler/favorite_api.dart';

class ApiService {
  static final ApiService _apiService = ApiService._internal();

  factory ApiService() => _apiService;

  ApiService._internal();

  late final ApiClient _apiClient = ApiClient();

  late final Uri _baseUrl = Uri.parse(ApiClient.baseUrl);

  //Handlers
  AuthenticationApi? _authenticationApi;

  EventApi? _eventApi;

  UsersApi? _usersApi;

  GuestApi? _guestApi;

  SharedApi? _sharedApi;

  FavoriteApi? _favoriteApi;

  EventApiInvite? _eventApiInvite;

  ItemCreateApi? _itemCreateApi;

  ItemUploadApi? _itemUploadApi;

  FavoriteApi get favoriteApi => _favoriteApi ??= FavoriteApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  GuestApi get guestApi => _guestApi ??= GuestApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  AuthenticationApi get authenticationApi =>
      _authenticationApi ??= AuthenticationApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  EventApi get eventApi => _eventApi ??= EventApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  UsersApi get usersApi => _usersApi ??= UsersApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  EventApiInvite get eventInviteApi => _eventApiInvite ??= EventApiInvite(
        apiClient: _apiClient,
        baseUri: _baseUrl,
      );

  SharedApi get sharedApi => _sharedApi ??= SharedApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  ItemCreateApi get itemCreateApi => _itemCreateApi ??= ItemCreateApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );

  ItemUploadApi get itemUploadApi => _itemUploadApi ??= ItemUploadApi(
        apiClient: _apiClient,
        baseUrl: _baseUrl,
      );
}
