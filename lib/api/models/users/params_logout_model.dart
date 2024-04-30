import 'package:freezed_annotation/freezed_annotation.dart';

part 'params_logout_model.g.dart';

part 'params_logout_model.freezed.dart';

@freezed
class ParamsLogoutModel with _$ParamsLogoutModel {
  factory ParamsLogoutModel({
    @JsonKey(name: "login") required String login,
    @JsonKey(name: "pass") required String pass,
  }) = _ParamsLogoutModel;

  factory ParamsLogoutModel.fromJson(Map<String, dynamic> json) =>
      _$ParamsLogoutModelFromJson(json);
}
