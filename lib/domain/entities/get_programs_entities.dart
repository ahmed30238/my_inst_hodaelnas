import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/data/models/home/get_programs_model/get_programs_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramsEntity {
  @JsonKey(name: "data")
  List<GetProgramsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetProgramsEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetProgramsDatumEntity {
  static int? customInt(val) => int.tryParse(val?.toString() ?? "");
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "duration", fromJson: customInt)
  int? duration;
  @JsonKey(name: "specialization_id")
  List<int>? specializationId;
  @JsonKey(name: "renew")
  dynamic renew;
  @JsonKey(name: "session_type")
  dynamic sessionType;
  @JsonKey(name: "relation_type")
  dynamic relationType;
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
  @JsonKey(name: "current_subscription", fromJson: customInt)
  int? currentSubscription;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "cover")
  String? cover;
  @JsonKey(name: "next_session")
  DateTime? nextSession;
  @JsonKey(name: "program_type")
  dynamic programType;
  @JsonKey(name: "number_of_sessions")
  int? numberOfSessions;
  @JsonKey(name: "instructurs")
  List<GetProgramsInstructurModel>? instructurs;
  @JsonKey(name: "special_for")
  String? specialFor;
  @JsonKey(name: "number_of_students")
  int? numberOfStudents;
  @JsonKey(name: "price")
  String? price;
  @JsonKey(name: "currency")
  String? currency;
  @JsonKey(name: "status")
  GetMySessionsStatusModel? status;
  @JsonKey(name: "host")
  GetProgramsHostModel? host;

  GetProgramsDatumEntity({
    this.id,
    this.title,
    this.label,
    this.description,
    this.duration,
    this.specializationId,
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
    this.cover,
    this.nextSession,
    this.programType,
    this.numberOfSessions,
    this.instructurs,
    this.specialFor,
    this.numberOfStudents,
    this.price,
    this.currency,
    this.status,
    this.host,
  });
}

class GetProgramsHostEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "icon")
  dynamic icon;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "link")
  dynamic link;

  GetProgramsHostEntity({
    this.id,
    this.title,
    this.icon,
    this.type,
    this.link,
  });
}

class GetProgramsInstructurEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  GetProgramsInstructurEntity({
    this.id,
    this.name,
    this.image,
  });
}

// class StatusEntity {
//   @JsonKey(name: "label")
//   String? label;
//   @JsonKey(name: "key")
//   String? key;
//   @JsonKey(name: "color")
//   String? color;

//   StatusEntity({
//     this.label,
//     this.key,
//     this.color,
//   });
// }
