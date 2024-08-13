import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/state/app_state.dart';

class ProfileScreenVmFactory
    extends VmFactory<AppState, ProfileScreenConnector, ProfileScreenVm> {
  @override
  fromStore() => ProfileScreenVm(extractProfile: _profileResult());

  Async<ProfileExtractModel?> _profileResult() {
    return Async(state.profile);
  }
}

class ProfileScreenVm extends Vm {
  ProfileScreenVm({
    required this.extractProfile,
  }) : super(equals: [extractProfile]);

  final Async<ProfileExtractModel?> extractProfile;
}
