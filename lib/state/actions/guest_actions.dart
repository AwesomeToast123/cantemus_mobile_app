import 'dart:async';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class GuestListAction extends ReduxAction<AppState> {
  @override
  Future<AppState> reduce() async {
    final guest = await ApiService().guestApi!.showGuest(offset: 5, limit: 15);
    return state.copyWith(guestList: guest);
  }
}
