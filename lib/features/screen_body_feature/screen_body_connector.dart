import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/screen_body_feature/screen_body_vm.dart';
import 'package:cantemus_mobile/state/actions/event_actions.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:cantemus_mobile/widgets/screen_body_widget/screen_body_portrait.dart';
import 'package:flutter/cupertino.dart';

class ScreenBodyConnector extends StatelessWidget {
  const ScreenBodyConnector({
    required this.isGuest,
    Key? key,
  }) : super(key: key);

  final bool isGuest;
  
  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, ScreenBodyVm>(
      vm: () => ScreenBodyVmFactory(),
      onInit: (store) => store.dispatchAndWait(GetEventAction(actionKey: '')),
      builder: (context, vm) => ScreenBodyPortrait(
        eventResult: vm.extractEvents,
        isGuest: isGuest,
        key: key,
      ),
    );
  }
}
