import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/network/api_client.dart';
import 'features/movie/data/datasources/movie_remote_data_source.dart';
import 'features/movie/data/repositories/movie_repository_impl.dart';
import 'features/movie/domain/repositories/movie_repository.dart';
import 'features/movie/domain/usecases/get_movie_detail.dart';
import 'features/movie/domain/usecases/get_movie_videos.dart';
import 'features/movie/domain/usecases/get_upcoming_movies.dart';
import 'features/movie/domain/usecases/search_movies.dart';
import 'features/movie/presentation/cubit/movie_detail_cubit.dart';
import 'features/movie/presentation/cubit/search_movies_cubit.dart';
import 'features/movie/presentation/cubit/upcoming_movies_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => Dio());

  // Core
  sl.registerLazySingleton(() => ApiClient(dio: sl()));

  // Features - Movie
  // Bloc
  sl.registerFactory(() => UpcomingMoviesCubit(getUpcomingMovies: sl()));
  sl.registerFactory(
    () => MovieDetailCubit(getMovieDetail: sl(), getMovieVideos: sl()),
  );
  sl.registerFactory(() => SearchMoviesCubit(searchMovies: sl()));

  // UseCases
  sl.registerLazySingleton(() => GetUpcomingMovies(sl()));
  sl.registerLazySingleton(() => GetMovieDetail(sl()));
  sl.registerLazySingleton(() => GetMovieVideos(sl()));
  sl.registerLazySingleton(() => SearchMovies(sl()));

  // Repository
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(client: sl()),
  );
}
