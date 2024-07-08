import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_up_feature/sign_up_vm.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_up_feature/signup_screen.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/cupertino.dart';

class SignUpConnector extends StatelessWidget {
  const SignUpConnector({
    this.eventDetail,
    super.key,
  });

  final Async<List<EventModel>>? eventDetail;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, SignUpBodyVm>(
      vm: () => SignUpVmFactory(),
      builder: (context, vm) => SignUpScreen(eventDetail: eventDetail),
    );
  }
}
