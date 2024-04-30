import 'package:cantemus_mobile/api/models/users/params_logout_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_logout_model.g.dart';

part 'user_logout_model.freezed.dart';

@freezed
class UserLogoutModel with _$UserLogoutModel {
  factory UserLogoutModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<ParamsLogoutModel> params,
  }) = _UserLogoutModel;

  factory UserLogoutModel.fromJson(Map<String, dynamic> json) =>
      _$UserLogoutModelFromJson(json);
}
