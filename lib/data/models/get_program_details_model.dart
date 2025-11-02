import 'package:eazifly/domain/entities/get_program_details_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/general_entities/taps_entities/session_item_entity.dart';

part 'get_program_details_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsModel extends GetProgramDetailsEntity {
  GetProgramDetailsModel();

  factory GetProgramDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsDataModel extends GetProgramDetailsData {
  GetProgramDetailsDataModel();

  factory GetProgramDetailsDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsInstructorModel extends GetProgramDetailsInstructor {
  GetProgramDetailsInstructorModel();

  factory GetProgramDetailsInstructorModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetProgramDetailsInstructorModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsInstructorModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsSpecializationModel
    extends GetProgramDetailsSpecialization {
  GetProgramDetailsSpecializationModel();

  factory GetProgramDetailsSpecializationModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetProgramDetailsSpecializationModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsSpecializationModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsStatusModel extends GetProgramDetailsStatus {
  GetProgramDetailsStatusModel();

  factory GetProgramDetailsStatusModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsStatusModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsPaymentMethodModel
    extends GetProgramDetailsPaymentMethod {
  GetProgramDetailsPaymentMethodModel();

  factory GetProgramDetailsPaymentMethodModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetProgramDetailsPaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsPaymentMethodModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsPlanModel extends GetProgramDetailsPlan {
  GetProgramDetailsPlanModel();

  factory GetProgramDetailsPlanModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsPlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsPlanModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsProgramContentModel
    extends GetProgramDetailsProgramContent {
  GetProgramDetailsProgramContentModel();

  factory GetProgramDetailsProgramContentModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetProgramDetailsProgramContentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsProgramContentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsChapterModel extends GetProgramDetailsChapter {
  GetProgramDetailsChapterModel();

  factory GetProgramDetailsChapterModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsChapterModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsChapterModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsLessonModel extends GetProgramDetailsLesson {
  GetProgramDetailsLessonModel();

  factory GetProgramDetailsLessonModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsLessonModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsLessonModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsUserModel extends GetProgramDetailsUser {
  GetProgramDetailsUserModel();

  factory GetProgramDetailsUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsUserModelToJson(this);
}
