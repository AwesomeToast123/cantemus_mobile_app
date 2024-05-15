import 'package:cantemus_mobile/api/models/authentication/param_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_model.freezed.dart';

part 'signup_model.g.dart';

@freezed
class SignUpModel with _$SignUpModel {
  factory SignUpModel({
    @JsonKey(name: "params") required List<ParamModel> params,
    @JsonKey(name: "id") required int id,
  }) = _SignUpModel;

  factory SignUpModel.fromJson(Map<String, dynamic> json) =>
      _$SignUpModelFromJson(json);
}
