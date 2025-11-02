import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/show_all_hosts_entities.dart';

class ShowAllHostsUseCase
    extends BaseUseCase<ShowAllHostsEntities, NoParameter> {
  BaseRepository baseRepository;

  ShowAllHostsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ShowAllHostsEntities>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.showAllHosts();
  }
}
