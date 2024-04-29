import 'package:freezed_annotation/freezed_annotation.dart';

part 'param_model.freezed.dart';

part 'param_model.g.dart';

@freezed
class ParamModel with _$ParamModel {
  factory ParamModel({
    @JsonKey(name: "email") required String email,
    @JsonKey(name: "password") required String password,
  }) = _ParamModel;

  factory ParamModel.fromJson(Map<String, dynamic> json) =>
      _$ParamModelFromJson(json);
}
