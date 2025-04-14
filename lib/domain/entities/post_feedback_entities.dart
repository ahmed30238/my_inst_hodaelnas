import 'package:eazifly/data/models/user/feedback_models/post_feedback_model/post_feedback_model.dart';
import 'package:json_annotation/json_annotation.dart';

class PostFeedbackEntities {
  @JsonKey(name: "data")
  PostFeedbackData? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  PostFeedbackEntities({
    this.data,
    this.status,
    this.message,
  });
}

class PostFeedbackDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "feedback")
  String? feedback;
  PostFeedbackDataEntities({
    this.id,
    this.instructor,
    this.user,
    this.feedback,
  });
}
