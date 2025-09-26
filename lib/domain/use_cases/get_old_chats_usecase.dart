import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_old_chats_entities.dart';

class GetOldChatsUsecase
    extends BaseUsecase<GetOldChatsEntities, GetOldChatsParameter> {
  final BaseRepository baseRepository;

  GetOldChatsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetOldChatsEntities>> call({
    required GetOldChatsParameter parameter,
  }) async {
    return await baseRepository.getOldChats(
      type: parameter.type,
      chatType: parameter.chatType,
    );
  }
}

class GetOldChatsParameter {
  final String type;
  final String chatType;

  GetOldChatsParameter({required this.type, required this.chatType});
}
