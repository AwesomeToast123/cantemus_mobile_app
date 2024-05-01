import 'package:freezed_annotation/freezed_annotation.dart';

part 'guest_list_model_page.g.dart';

part 'guest_list_model_page.freezed.dart';

@freezed
class GuestListModelPage with _$GuestListModelPage {
  factory GuestListModelPage({
    @JsonKey(name: "offset") required int offset,
    @JsonKey(name: "count") required int count,
  }) = _GuestListModelPage;

  factory GuestListModelPage.fromJson(Map<String, dynamic> json) =>
      _$GuestListModelPageFromJson(json);
}
