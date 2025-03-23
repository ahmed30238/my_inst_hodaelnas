import "package:eazifly/data/data_source/remote_data_source.dart";
import "package:eazifly/data/repo/repo.dart";
import "package:eazifly/domain/base_repo/repo.dart";
import "package:eazifly/domain/use_cases/get_my_sessions_usecase.dart";
import "package:eazifly/domain/use_cases/usecases.dart";
import "package:get_it/get_it.dart";

GetIt sl = GetIt.instance;

class ServiceLocator {
  init() {
    sl.registerLazySingleton<BaseRemoteDataSource>(
      () => RemoteDataSource(),
    );
    sl.registerLazySingleton<BaseRepository>(
      () => Repositroy(baseRemoteDataSource: sl()),
    );
    sl.registerLazySingleton(
      () => LoginUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetMySessionsUsecase(baseRepository: sl()),
    );
  }
}
