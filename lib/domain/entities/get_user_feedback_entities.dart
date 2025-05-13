import 'package:eazifly/data/models/user/feedback_models/user_feedback_model/user_feedback_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetUserFeedbackEntities {
  @JsonKey(name: "data")
  List<GetUserFeedbackDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetUserFeedbackEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetUserFeedbackDatumEntities {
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
  GetUserFeedbackDatumEntities({
    this.id,
    this.instructor,
    this.user,
    this.feedback,
    this.date,
    this.isRead,
  });
}
