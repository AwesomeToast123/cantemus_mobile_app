import 'package:cantemus_mobile/api/models/events/delete_event_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_event_model.g.dart';

part 'delete_event_model.freezed.dart';

@freezed
class DeleteEventModel with _$DeleteEventModel {
  factory DeleteEventModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<DeleteEventParamsModel> params,
  }) = _DeleteEventModel;

  factory DeleteEventModel.fromJson(Map<String, dynamic> json) =>
      _$DeleteEventModelFromJson(json);
}
