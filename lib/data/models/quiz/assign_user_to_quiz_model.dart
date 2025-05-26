import 'package:eazifly/domain/entities/assign_users_to_quiz_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'assign_user_to_quiz_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AssignUserToQuizModel extends AssignUsersToQuizEntities {
  AssignUserToQuizModel();

  factory AssignUserToQuizModel.fromJson(Map<String, dynamic> json) =>
      _$AssignUserToQuizModelFromJson(json);

  Map<String, dynamic> toJson() => _$AssignUserToQuizModelToJson(this);
}

class AssignUsersToQuizToJson {
  final int quizId;
  final List<int> userIds;
  final int programId;

  AssignUsersToQuizToJson({
    required this.quizId,
    required this.userIds,
    required this.programId,
  });
  Map<String, dynamic> toJson() {
    return {
      'program_id': programId,
      'quiz_id': quizId,
      'user_ids': userIds,
    };
  }
}
