import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/general_models/taps_models/report_model.dart';
import '../../base_entity/paginated_response_entity.dart';

class GeneralReportsEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GeneralReportItemModel>? data;

  GeneralReportsEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GeneralReportItemEntity {
  @JsonKey(name: "report_maker_type")
  String? reportMakerType;
  @JsonKey(name: "report_maker_id")
  String? reportMakerId;
  @JsonKey(name: "report_maker_name")
  String? reportMakerName;
  @JsonKey(name: "report_maker_image")
  String? reportMakerImage;
  @JsonKey(name: "report_for_type")
  String? reportForType;
  @JsonKey(name: "report_for_name")
  String? reportForName;
  @JsonKey(name: "report_for_id")
  String? reportForId;
  @JsonKey(name: "report_for_image")
  String? reportForImage;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "meeting_session_id")
  String? meetingSessionId;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  GeneralReportItemEntity({
    this.reportMakerType,
    this.reportMakerName,
    this.createdAt,
    this.reportForType,
    this.reportForName,
    this.program,
    this.reportForId,
    this.reportForImage,
    this.reportMakerId,
    this.reportMakerImage,
    this.meetingSessionId,
  });
}
