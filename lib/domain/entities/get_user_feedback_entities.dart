import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/general_models/taps_models/feedbacks_model.dart';

class GeneralFeedbacksListEntities extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GeneralFeedbackDatumModel>? data;

  GeneralFeedbacksListEntities({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GeneralFeedbackDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "feedback")
  String? feedback;
  @JsonKey(name: "date")
  DateTime? date;
  @JsonKey(name: "is_read")
  bool? isRead;

  GeneralFeedbackDatumEntity({
    this.id,
    this.instructor,
    this.user,
    this.feedback,
    this.date,
    this.isRead,
  });
}
