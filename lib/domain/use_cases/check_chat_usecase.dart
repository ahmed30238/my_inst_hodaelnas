import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/check_chat_entity.dart';

class CheckChatUsecase
    extends BaseUseCase<CheckChatEntity, CheckChatParameters> {
  final BaseRepository baseRepository;

  CheckChatUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, CheckChatEntity>> call({
    required CheckChatParameters parameter,
  }) async {
    return await baseRepository.checkChat(data: parameter.data);
  }
}

class CheckChatParameters {
  final CheckChatTojson data;

  CheckChatParameters({required this.data});
}
