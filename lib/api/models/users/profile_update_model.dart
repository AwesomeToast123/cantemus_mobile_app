import 'package:cantemus_mobile/api/models/users/user_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_update_model.g.dart';

part 'profile_update_model.freezed.dart';

@freezed
class ProfileUpdateModel with _$ProfileUpdateModel {
  factory ProfileUpdateModel({
    @JsonKey(name: "params") required List<UserParamsModel> params,
    @JsonKey(name: "id") required int id,
  }) = _ProfileUpdateModel;

  factory ProfileUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateModelFromJson(json);
}
