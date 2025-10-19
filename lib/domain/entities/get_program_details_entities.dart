import 'package:eazifly/data/models/get_program_details_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramDetailsEntity {
  @JsonKey(name: "data")
  GetProgramDetailsDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetProgramDetailsEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetProgramDetailsData {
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
  String? image;
  @JsonKey(name: "cover")
  String? cover;
  @JsonKey(name: "status")
  GetProgramDetailsStatusModel? status;
  @JsonKey(name: "faqs")
  List<dynamic>? faqs;
  @JsonKey(name: "specialization")
  List<String>? specialization;
  @JsonKey(name: "specialization_id")
  List<int>? specializationId;
  @JsonKey(name: "instructors")
  List<GetProgramDetailsInstructorModel>? instructors;
  @JsonKey(name: "users")
  List<GetProgramDetailsUserModel>? users;
  @JsonKey(name: "payment_methods")
  List<GetProgramDetailsPaymentMethodModel>? paymentMethods;
  @JsonKey(name: "program_content")
  List<GetProgramDetailsProgramContentModel>? programContent;
  @JsonKey(name: "plans")
  List<GetProgramDetailsPlanModel>? plans;
  @JsonKey(name: "number of students")
  int? numberOfStudents;

  GetProgramDetailsData({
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
    this.cover,
    this.status,
    this.faqs,
    this.specialization,
    this.specializationId,
    this.instructors,
    this.users,
    this.paymentMethods,
    this.programContent,
    this.plans,
    this.numberOfStudents,
  });
}

class GetProgramDetailsInstructor {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name_en")
  String? nameEn;
  @JsonKey(name: "name_ar")
  String? nameAr;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "status")
  GetProgramDetailsStatusModel? status;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "amount_per_hour")
  String? amountPerHour;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "address")
  String? address;
  @JsonKey(name: "age")
  String? age;
  @JsonKey(name: "experience_years")
  String? experienceYears;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "can_approve_question")
  String? canApproveQuestion;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "specializations")
  List<GetProgramDetailsSpecializationModel>? specializations;
  @JsonKey(name: "instructor_payment_method_id")
  int? instructorPaymentMethodId;
  @JsonKey(name: "token")
  dynamic token;

  GetProgramDetailsInstructor({
    this.id,
    this.nameEn,
    this.nameAr,
    this.phone,
    this.status,
    this.email,
    this.amountPerHour,
    this.whatsApp,
    this.createdAt,
    this.address,
    this.age,
    this.experienceYears,
    this.gender,
    this.canApproveQuestion,
    this.image,
    this.specializations,
    this.instructorPaymentMethodId,
    this.token,
  });
}

class GetProgramDetailsSpecialization {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;

  GetProgramDetailsSpecialization({
    this.id,
    this.title,
  });
}

class GetProgramDetailsStatus {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "key")
  String? key;
  @JsonKey(name: "color")
  String? color;

  GetProgramDetailsStatus({
    this.label,
    this.key,
    this.color,
  });
}

class GetProgramDetailsPaymentMethod {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "how_to_use")
  String? howToUse;
  @JsonKey(name: "pay_on")
  String? payOn;
  @JsonKey(name: "program_id")
  String? programId;

  GetProgramDetailsPaymentMethod({
    this.id,
    this.title,
    this.description,
    this.image,
    this.howToUse,
    this.payOn,
    this.programId,
  });
}

class GetProgramDetailsPlan {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "currency")
  String? currency;
  @JsonKey(name: "price")
  String? price;
  @JsonKey(name: "discount_price")
  String? discountPrice;
  @JsonKey(name: "subscripe_days")
  String? subscripeDays;
  @JsonKey(name: "duration")
  String? duration;
  @JsonKey(name: "number_of_session_per_week")
  String? numberOfSessionPerWeek;
  @JsonKey(name: "is_special_plan")
  bool? isSpecialPlan;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "plan_title")
  String? planTitle;
  @JsonKey(name: "subscription_plan")
  String? subscriptionPlan;

  GetProgramDetailsPlan({
    this.id,
    this.title,
    this.program,
    this.label,
    this.description,
    this.currency,
    this.price,
    this.discountPrice,
    this.subscripeDays,
    this.duration,
    this.numberOfSessionPerWeek,
    this.isSpecialPlan,
    this.type,
    this.planTitle,
    this.subscriptionPlan,
  });
}

class GetProgramDetailsProgramContent {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "chapters")
  List<GetProgramDetailsChapterModel>? chapters;

  GetProgramDetailsProgramContent({
    this.id,
    this.title,
    this.description,
    this.chapters,
  });
}

class GetProgramDetailsChapter {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "file")
  dynamic file;
  @JsonKey(name: "file_type")
  dynamic fileType;
  @JsonKey(name: "lessons")
  List<GetProgramDetailsLessonModel>? lessons;

  GetProgramDetailsChapter({
    this.id,
    this.title,
    this.description,
    this.file,
    this.fileType,
    this.lessons,
  });
}

class GetProgramDetailsLesson {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "is_finished")
  String? isFinished;
  @JsonKey(name: "points")
  String? points;
  @JsonKey(name: "is_done")
  bool? isDone;

  GetProgramDetailsLesson({
    this.id,
    this.title,
    this.description,
    this.isFinished,
    this.points,
    this.isDone,
  });
}

class GetProgramDetailsUser {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "image")
  String? image;

  GetProgramDetailsUser({
    this.id,
    this.name,
    this.email,
    this.image,
  });
}