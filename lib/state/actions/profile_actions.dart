import 'dart:async';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class GetProfileAction extends LoadingAction {
  GetProfileAction({
    required this.uuid,
    required super.actionKey,
  });

  final String uuid;
  
  @override
  Future<AppState> reduce() async {
    final profile = await ApiService().usersApi.profile(uuid: uuid);
    return state.copyWith(profile: profile);
  }
}
