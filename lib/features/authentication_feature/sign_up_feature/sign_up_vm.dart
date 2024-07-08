import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/authentication/signup_model.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_up_feature/sign_up_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class SignUpVmFactory
    extends VmFactory<AppState, SignUpConnector, SignUpBodyVm> {
  @override
  fromStore() => SignUpBodyVm(signUp: _signUp());

  Async<SignUpModel?> _signUp() {
    return Async(state.signUp);
  }
}

class SignUpBodyVm extends Vm {
  SignUpBodyVm({
    required this.signUp,
  }) : super(equals: [signUp]);

  final Async<SignUpModel?> signUp;
}
