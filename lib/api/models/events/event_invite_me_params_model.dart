import 'package:cantemus_mobile/api/models/events/events_page_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_invite_me_params_model.g.dart';

part 'event_invite_me_params_model.freezed.dart';

@freezed
class EventInviteMeParamsModel with _$EventInviteMeParamsModel {
  factory EventInviteMeParamsModel({
    @JsonKey(name: "page") required List<EventsPageModel> page,
  }) = _EventInviteMeParamsModel;

  factory EventInviteMeParamsModel.fromJson(Map<String, dynamic> json) =>
      _$EventInviteMeParamsModelFromJson(json);
}
