import 'package:cantemus_mobile/api/models/authentication/param_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_password_model.g.dart';

part 'confirm_password_model.freezed.dart';

@freezed
class ConfirmPasswordModel with _$ConfirmPasswordModel {
  factory ConfirmPasswordModel({
    @JsonKey(name: "params") required List<ParamModel> params,
    @JsonKey(name: "id") required int id,
  }) = _ConfirmPasswordModel;

  factory ConfirmPasswordModel.fromJson(Map<String, dynamic> json) =>
      _$ConfirmPasswordModelFromJson(json);
}
