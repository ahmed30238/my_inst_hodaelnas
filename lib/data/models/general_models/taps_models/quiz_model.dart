import 'package:json_annotation/json_annotation.dart';

import '../../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';
import '../pagination_model.dart';

part 'quiz_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralQuizzesListModel extends GeneralQuizzesListEntity {
  GeneralQuizzesListModel();

  factory GeneralQuizzesListModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralQuizzesListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralQuizzesListModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralQuizzesListDatumModel extends GeneralQuizzesListDatumEntity {
  GeneralQuizzesListDatumModel();

  factory GeneralQuizzesListDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralQuizzesListDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralQuizzesListDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralQuizzesListQuestionModel extends GeneralQuizzesListQuestionEntity {
  GeneralQuizzesListQuestionModel();

  factory GeneralQuizzesListQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralQuizzesListQuestionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GeneralQuizzesListQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralQuizzesListOptionModel extends GeneralQuizzesListOptionEntity {
  GeneralQuizzesListOptionModel();

  factory GeneralQuizzesListOptionModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralQuizzesListOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralQuizzesListOptionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralQuizzesListUserAnswerModel
    extends GeneralQuizzesListUserAnswerEntity {
  GeneralQuizzesListUserAnswerModel();

  factory GeneralQuizzesListUserAnswerModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GeneralQuizzesListUserAnswerModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GeneralQuizzesListUserAnswerModelToJson(this);
}
