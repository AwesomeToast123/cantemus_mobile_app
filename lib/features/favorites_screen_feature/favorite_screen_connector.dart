import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorite_screen_vm.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorites_screen_display/favorites_screen_portrait.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class FavoriteScreenConnector extends StatelessWidget {
  const FavoriteScreenConnector({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, FavoriteScreenVm>(
      vm: () => FavoriteScreenVmFactory(),
      onInit: (store) => store.dispatchAndWait(GetEventAction(actionKey: '')),
      builder: (context, vm) => FavoritesScreenPortrait(
        eventResult: vm.extractEvents,
      ),
    );
  }
}
