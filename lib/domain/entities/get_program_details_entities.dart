import 'package:eazifly/data/models/get_program_details_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramDetailsEntities {
  @JsonKey(name: "data")
  GetProgramDetailsDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetProgramDetailsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetProgramDetailsDataEntities {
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
  @JsonKey(name: "limit_users")
  String? limitUsers;
  @JsonKey(name: "why_us")
  List<dynamic>? whyUs;
  @JsonKey(name: "learning_track")
  String? learningTrack;
  @JsonKey(name: "program_type")
  String? programType;
  @JsonKey(name: "special_for")
  String? specialFor;
  @JsonKey(name: "installment")
  String? installment;
  @JsonKey(name: "category")
  String? category;
  @JsonKey(name: "image")
  dynamic image;
  @JsonKey(name: "faqs")
  List<dynamic>? faqs;
  @JsonKey(name: "specialization")
  String? specialization;
  @JsonKey(name: "instructors")
  List<GetProgramDetailsInstructorModel>? instructors;
  @JsonKey(name: "users")
  List<dynamic>? users;
  @JsonKey(name: "sessions")
  List<dynamic>? sessions;
  @JsonKey(name: "quizzes")
  List<GetProgramDetailsQuizModel>? quizzes;
  @JsonKey(name: "next_session")
  dynamic nextSession;
  @JsonKey(name: "payment_methods")
  List<GetProgramDetailsPaymentMethodModel>? paymentMethods;
  @JsonKey(name: "program_content")
  List<dynamic>? programContent;

  GetProgramDetailsDataEntities({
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
    this.limitUsers,
    this.whyUs,
    this.learningTrack,
    this.programType,
    this.specialFor,
    this.installment,
    this.category,
    this.image,
    this.faqs,
    this.specialization,
    this.instructors,
    this.users,
    this.sessions,
    this.quizzes,
    this.nextSession,
    this.paymentMethods,
    this.programContent,
  });
}

class GetProgramDetailsInstructorEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name_en")
  String? nameEn;
  @JsonKey(name: "name_ar")
  String? nameAr;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "address")
  String? address;
  @JsonKey(name: "age")
  String? age;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "can_approve_question")
  String? canApproveQuestion;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "AvailabilityTime")
  List<GetProgramDetailsAvailabilityTimeModel>? availabilityTime;
  @JsonKey(name: "specializations")
  List<GetProgramDetailsSpecializationModel>? specializations;
  @JsonKey(name: "token")
  dynamic token;
  GetProgramDetailsInstructorEntities({
    this.id,
    this.nameEn,
    this.nameAr,
    this.phone,
    this.whatsApp,
    this.address,
    this.age,
    this.gender,
    this.canApproveQuestion,
    this.image,
    this.availabilityTime,
    this.specializations,
    this.token,
  });
}

class GetProgramDetailsAvailabilityTimeEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "day")
  String? day;
  @JsonKey(name: "start_time")
  String? startTime;
  @JsonKey(name: "end_time")
  String? endTime;
  GetProgramDetailsAvailabilityTimeEntities({
    this.id,
    this.day,
    this.startTime,
    this.endTime,
  });
}

class GetProgramDetailsSpecializationEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;

  GetProgramDetailsSpecializationEntities({
    this.id,
    this.title,
  });
}

class GetProgramDetailsPaymentMethodEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "image")
  dynamic image;
  @JsonKey(name: "pay_on")
  String? payOn;
  GetProgramDetailsPaymentMethodEntities({
    this.id,
    this.title,
    this.description,
    this.image,
    this.payOn,
  });
}

class GetProgramDetailsQuizEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "number_of_questions")
  String? numberOfQuestions;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<dynamic>? questions;
  @JsonKey(name: "deadline")
  dynamic deadline;
  GetProgramDetailsQuizEntities({
    this.id,
    this.level,
    this.numberOfQuestions,
    this.programId,
    this.instructorId,
    this.questions,
    this.deadline,
  });
}
