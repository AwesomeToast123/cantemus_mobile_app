import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/sign_in_vm.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/signin_screen.dart';
import 'package:cantemus_mobile/state/app_state.dart';
import 'package:flutter/cupertino.dart';

class SignInConnector extends StatelessWidget {
  const SignInConnector({
    this.isConnected,
    super.key,
  });

  final bool? isConnected;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, SignInBodyVm>(
      vm: () => SignInVmFactory(),
      builder: (context, vm) => SignInScreen(
        isConnected: isConnected,
      ),
    );
  }
}
