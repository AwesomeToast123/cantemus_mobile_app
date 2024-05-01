import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_event_params_model.g.dart';

part 'delete_event_params_model.freezed.dart';

@freezed
class DeleteEventParamsModel with _$DeleteEventParamsModel {
  factory DeleteEventParamsModel({
    @JsonKey(name: "event") required String eventUuid,
  }) = _DeleteEventParamsModel;

  factory DeleteEventParamsModel.fromJson(Map<String, dynamic> json) =>
      _$DeleteEventParamsModelFromJson(json);
}
