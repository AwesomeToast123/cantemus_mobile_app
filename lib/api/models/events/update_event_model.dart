import 'package:cantemus_mobile/api/models/events/update_event_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_event_model.g.dart';

part 'update_event_model.freezed.dart';

@freezed
class UpdateEventModel with _$UpdateEventModel {
  factory UpdateEventModel({
    @JsonKey(name: "params") required List<UpdateEventModelParams> params,
    @JsonKey(name: "id") required int id,
  }) = _UpdateEventModel;

  factory UpdateEventModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateEventModelFromJson(json);
}
