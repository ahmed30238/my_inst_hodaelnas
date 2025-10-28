import 'package:eazifly/domain/entities/base_entity/base_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/sessions/rate_meeting_session/get_rate_options_model.dart';

class GetRateOptionsEntity extends BaseResponseEntity {
  List<GetRateOptionsDatumModel>? data;

  GetRateOptionsEntity({this.data, super.message, super.status});
}

class GetRateOptionsDatumEntity {
  int? id;
  String? title;
  @JsonKey(name: "rate_for")
  String? rateFor;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "title_ar")
  String? titleAr;

  GetRateOptionsDatumEntity({
    this.createdAt,
    this.titleAr,
    this.rateFor,
    this.id,
    this.title,
  });
}
