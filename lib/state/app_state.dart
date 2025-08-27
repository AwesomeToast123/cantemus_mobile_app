import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/authentication/signin_model.dart';
import 'package:cantemus_mobile/api/models/authentication/signup_model.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/api/models/favorites/favorite_extract_model.dart';
import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/api/models/guest/guest_list_model.dart';
import 'package:cantemus_mobile/api/models/shared/shared_extract_model.dart';
import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_state.freezed.dart';

part 'app_state.g.dart';

@freezed
class AppState with _$AppState {
  factory AppState({
    @Default(<EventModel>[]) List<EventModel> events,
    @Default(<FileExtractModel>[]) List<FileExtractModel> extractFile,
    @Default(<EventExtractModel>[]) List<EventExtractModel> extractEvents,
    @Default(<SharedExtractModel>[]) List<SharedExtractModel> extractSharedItems,
    @Default(<EventModel>[]) List<EventModel> filterEvents,
    @Default(<GuestListModel>[]) List<GuestListModel> guestList,
    @Default(<EventExtractModel>[]) List<EventExtractModel> eventSearch,
    @Default(<SharedExtractModel>[]) List<SharedExtractModel> sharedSearch,
    @Default(<FileExtractModel>[]) List<FileExtractModel> fileSearch,
    @Default(<FavoriteExtractModel>[]) List<FavoriteExtractModel> favoriteSearch,
    @Default(<FavoriteExtractModel>[]) List<FavoriteExtractModel> favoriteList,
    @Default(null) EventExtractModel? eventDetail,
    @Default(null) ProfileExtractModel? profile,
    @Default(null) SignInModel? signIn,
    @Default(null) SignUpModel? signUp,
    @Default(Wait.empty) @JsonKey(ignore: true) Wait wait,
    @Default(false) bool isConnected,
  }) = _AppState;

  factory AppState.initial() => AppState(
    isConnected: true,
  );

  factory AppState.fromJson(Map<String, dynamic> json) =>
      _$AppStateFromJson(json);
}
