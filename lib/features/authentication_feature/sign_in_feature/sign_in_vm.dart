import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/authentication/signin_model.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/sign_in_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class SignInVmFactory
    extends VmFactory<AppState, SignInConnector, SignInBodyVm> {
  @override
  fromStore() => SignInBodyVm(signIn: _signIn());

  Async<SignInModel?> _signIn() {
    return Async(state.signIn);
  }
}

class SignInBodyVm extends Vm {
  SignInBodyVm({
    required this.signIn,
  }) : super(equals: [signIn]);

  final Async<SignInModel?> signIn;
}
