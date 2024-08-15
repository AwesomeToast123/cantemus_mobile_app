import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:cantemus_mobile/features/welcome_name_feature/welcome_name_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class WelcomeNameVmFactory
    extends VmFactory<AppState, WelcomeNameConnector, WelcomeNameVm> {
  @override
  fromStore() => WelcomeNameVm(extractProfile: _profileResult());

  Async<ProfileExtractModel?> _profileResult() {
    return Async(state.profile);
  }
}

class WelcomeNameVm extends Vm {
  WelcomeNameVm({required this.extractProfile})
      : super(equals: [extractProfile]);

  final Async<ProfileExtractModel?> extractProfile;
}
