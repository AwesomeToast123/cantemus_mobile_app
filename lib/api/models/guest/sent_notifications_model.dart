import 'package:cantemus_mobile/api/models/guest/sent_notifications_params_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sent_notifications_model.g.dart';

part 'sent_notifications_model.freezed.dart';

@freezed
class SentNotificationsModel with _$SentNotificationsModel {
  factory SentNotificationsModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "params") required List<SentNotificationsParamsModel> params,
  }) = _SentNotificationsModel;

  factory SentNotificationsModel.fromJson(Map<String, dynamic> json) =>
      _$SentNotificationsModelFromJson(json);
}
