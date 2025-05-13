import 'package:eazifly/data/models/home/get_my_students_model/get_my_students_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetMyStudentsEntities {
  @JsonKey(name: "data")
  List<GetMyStudentDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetMyStudentsEntities({
    this.data,
    this.message,
    this.status,
  });
}

class GetMySudentsDatumEntities {
  @JsonKey(name: "student")
  StudentModel? student;
  @JsonKey(name: "program")
  GetMyStudentProgramModel? program;

  GetMySudentsDatumEntities({
    required this.program,
    required this.student,
  });
}

class GetMyStudentsProgramEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "duration")
  String? duration;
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
  dynamic nextSession;
  @JsonKey(name: "sessions")
  List<GetMyStudentsSessionModel>? sessions;
  @JsonKey(name: "program_type")
  String? programType;
  @JsonKey(name: "special_for")
  String? specialFor;
  GetMyStudentsProgramEntities({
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

class GetMyStudentsSessionsEntities {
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
  String? duration;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "session_assignments")
  List<GetMyStudentsSessionAssignmentModel>? sessionAssignments;
  GetMyStudentsSessionsEntities({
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

class GetMyStudentsSessionAssignmentEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "studen_assignment")
  List<StudenAssignmentModel>? studenAssignment;

  GetMyStudentsSessionAssignmentEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.studenAssignment,
  });
}

class StudentAssignmentsEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "mark")
  String? mark;
  @JsonKey(name: "user_id")
  String? userId;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file")
  String? file;
  @JsonKey(name: "voice_note")
  String? voiceNote;
  @JsonKey(name: "instructor_note")
  dynamic instructorNote;
  @JsonKey(name: "instructor_voice_note")
  dynamic instructorVoiceNote;
  StudentAssignmentsEntities({
    this.id,
    this.status,
    this.mark,
    this.userId,
    this.fileType,
    this.file,
    this.voiceNote,
    this.instructorNote,
    this.instructorVoiceNote,
  });
}

class StudentEntities {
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
  String? bonus;
  @JsonKey(name: "age")
  String? age;
  @JsonKey(name: "feedback")
  List<dynamic>? feedback;
  @JsonKey(name: "token")
  dynamic token;
  @JsonKey(name: "fcm_token")
  dynamic fcmToken;
  StudentEntities({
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
    this.fcmToken,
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
