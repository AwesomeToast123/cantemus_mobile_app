import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_list_screen/events_list_screen.dart';
import 'package:cantemus_mobile/features/events_screen_feature/events_screen_vm.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/material.dart';

class EventsScreenConnector extends StatelessWidget {
  const EventsScreenConnector({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, EventsScreenVm>(
      onInit: (store) => store.dispatchAndWait(GetEventAction(actionKey: '')),
      vm: () => EventsScreenVmFactory(),
      builder: (context, vm) => EventsScreen(
        key: key,
        eventResult: vm.extractEvents,
      ),
    );
  }
}
