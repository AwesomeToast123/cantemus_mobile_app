import 'dart:async';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/actions/actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class FavoriteEventAction extends LoadingAction {
  FavoriteEventAction({required super.actionKey});

  @override
  FutureOr<AppState?> reduce() async {
    final events =
        await ApiService().favoriteApi.getFavoritePost(offset: 0, limit: 25);
    return state.copyWith();
  }
}
