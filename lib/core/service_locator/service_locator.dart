import "package:get_it/get_it.dart";


GetIt sl = GetIt.instance;

class ServiceLocator {
  init() {
    // sl.registerLazySingleton(
    //   () => GetTopRatedMoviesUseCase(baseMoviesRepo: sl()),
    // );
    // sl.registerLazySingleton(
    //   () => GetNowPlayingMoviesUsecase(baseMoviesRepo: sl()),
    // );
    // sl.registerLazySingleton<BaseMoviesRepo>(
    //   () => MovieRepository(baseRemoteDataSource: sl()),
    // );
    // sl.registerLazySingleton<BaseRemoteDataSource>(() => RemoteDatasource());
  }
}
