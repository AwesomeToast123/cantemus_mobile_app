import 'package:cantemus_mobile/api/models/users/params_refresh_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_refresh_model.g.dart';

part 'user_refresh_model.freezed.dart';

@freezed
class UserRefreshModel with _$UserRefreshModel {
  factory UserRefreshModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<ParamsRefreshModel> params,
  }) = _UserRefreshModel;

  factory UserRefreshModel.fromJson(Map<String, dynamic> json) =>
      _$UserRefreshModelFromJson(json);
}
