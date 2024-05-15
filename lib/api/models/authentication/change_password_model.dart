import 'package:cantemus_mobile/api/models/authentication/param_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_password_model.g.dart';

part 'change_password_model.freezed.dart';

@freezed
class ChangePasswordModel with _$ChangePasswordModel {
  factory ChangePasswordModel({
    @JsonKey(name: "params") required List<ParamModel> params,
    @JsonKey(name: "id") required int id,
  }) = _ChangePasswordModel;

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordModelFromJson(json);
}
