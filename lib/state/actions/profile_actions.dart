import 'dart:async';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetProfileAction extends LoadingAction {
  GetProfileAction({
    required super.actionKey,
  });

  SharedPreferences? sharedPreferences;

  @override
  Future<AppState> reduce() async {
    sharedPreferences = await SharedPreferences.getInstance();
    var uuid = sharedPreferences?.getString('uuid');

    final profile = await ApiService().usersApi.profile(uuid: uuid.toString());
    return state.copyWith(profile: profile);
  }
}
