import 'package:freezed_annotation/freezed_annotation.dart';

part 'params_refresh_model.g.dart';

part 'params_refresh_model.freezed.dart';

@freezed
class ParamsRefreshModel with _$ParamsRefreshModel {
  factory ParamsRefreshModel({
    @JsonKey(name: "login") required String login,
    @JsonKey(name: "pass") required String pass,
  }) = _ParamsRefreshModel;

  factory ParamsRefreshModel.fromJson(Map<String, dynamic> json) =>
      _$ParamsRefreshModelFromJson(json);
}
