import 'package:cantemus_mobile/api/models/events/event_invite_me_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_invite_me_model.g.dart';

part 'event_invite_me_model.freezed.dart';

@freezed
class EventInviteMeModel with _$EventInviteMeModel {
  factory EventInviteMeModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<EventInviteMeParamsModel> params,
  }) = _EventInviteMeModel;

  factory EventInviteMeModel.fromJson(Map<String, dynamic> json) =>
      _$EventInviteMeModelFromJson(json);
}
