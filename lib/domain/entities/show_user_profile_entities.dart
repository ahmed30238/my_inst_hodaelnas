import 'package:eazifly/data/models/home/get_programs_model/get_programs_model.dart';
import 'package:eazifly/data/models/home/show_user_profile_model/show_user_profile_model.dart';
import 'package:json_annotation/json_annotation.dart';

class ShowUserProfileEntities {
  @JsonKey(name: "data")
  UserProfileDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  ShowUserProfileEntities({
    this.data,
    this.status,
    this.message,
  });
}

class UserProfileDataEntities {
  @JsonKey(name: "user")
  UserModel? user;
  @JsonKey(name: "renew_date")
  DateTime? renewDate;
  @JsonKey(name: "program")
  UserProgramsModel? program;
  UserProfileDataEntities({
    this.user,
    this.renewDate,
    this.program,
  });
}

class UserEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  @JsonKey(name: "user_name")
  String? userName;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "parent_name")
  dynamic parentName;
  @JsonKey(name: "user_coupon")
  String? userCoupon;
  @JsonKey(name: "bonus")
  int? bonus;
  @JsonKey(name: "age")
  int? age;
  @JsonKey(name: "feedback")
  List<FeedbackModel>? feedback;
  @JsonKey(name: "token")
  dynamic token;

  UserEntities({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.phone,
    this.whatsApp,
    this.image,
    this.gender,
    this.parentName,
    this.userCoupon,
    this.bonus,
    this.age,
    this.feedback,
    this.token,
  });
}

class UserProgramSessionAssignmentEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "studen_assignment")
  List<UserProgramStudenAssignmentModel>? studenAssignment;
  UserProgramSessionAssignmentEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.studenAssignment,
  });
}

class UserProgramEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "duration")
  int? duration;
  @JsonKey(name: "renew")
  String? renew;
  @JsonKey(name: "session_type")
  String? sessionType;
  @JsonKey(name: "relation_type")
  String? relationType;
  @JsonKey(name: "slug")
  String? slug;
  @JsonKey(name: "goals")
  String? goals;
  @JsonKey(name: "content")
  String? content;
  @JsonKey(name: "why_us")
  String? whyUs;
  @JsonKey(name: "limit_users")
  String? limitUsers;
  @JsonKey(name: "learning_track")
  String? learningTrack;
  @JsonKey(name: "installment")
  String? installment;
  @JsonKey(name: "category")
  String? category;
  @JsonKey(name: "current_subscription")
  int? currentSubscription;
  @JsonKey(name: "image")
  dynamic image;
  @JsonKey(name: "next_session")
  DateTime? nextSession;
  @JsonKey(name: "sessions")
  List<UserProgramSessionModel>? sessions;
  UserProgramEntities({
    this.id,
    this.title,
    this.label,
    this.description,
    this.duration,
    this.renew,
    this.sessionType,
    this.relationType,
    this.slug,
    this.goals,
    this.content,
    this.whyUs,
    this.limitUsers,
    this.learningTrack,
    this.installment,
    this.category,
    this.currentSubscription,
    this.image,
    this.nextSession,
    this.sessions,
  });
}

class UserProgramStudenAssignmentEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "mark")
  int? mark;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file")
  String? file;
  @JsonKey(name: "voice_note")
  String? voiceNote;
  @JsonKey(name: "instructor_note")
  String? instructorNote;
  @JsonKey(name: "instructor_voice_note")
  dynamic instructorVoiceNote;
  UserProgramStudenAssignmentEntities({
    this.id,
    this.status,
    this.mark,
    this.fileType,
    this.file,
    this.voiceNote,
    this.instructorNote,
    this.instructorVoiceNote,
  });
}

class FeedbackEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "feedback")
  String? feedback;
  FeedbackEntities({
    this.id,
    this.instructor,
    this.user,
    this.feedback,
  });
}

class UserProgramSessionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "meeting_url")
  String? meetingUrl;
  @JsonKey(name: "session_date")
  DateTime? sessionDate;
  @JsonKey(name: "session_time")
  String? sessionTime;
  @JsonKey(name: "session_datetime")
  DateTime? sessionDatetime;
  @JsonKey(name: "duration")
  int? duration;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "session_assignments")
  List<ProgramSessionAssignmentModel>? sessionAssignments;
  UserProgramSessionEntities({
    this.id,
    this.instructor,
    this.user,
    this.meetingUrl,
    this.sessionDate,
    this.sessionTime,
    this.sessionDatetime,
    this.duration,
    this.program,
    this.status,
    this.sessionAssignments,
  });
}
