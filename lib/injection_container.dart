import 'package:get_it/get_it.dart';
import 'package:movie_box/cubits/movie_detail_cubit.dart';
import 'package:movie_box/cubits/search_movies_cubit.dart';
import 'package:movie_box/cubits/upcoming_movies_cubit.dart';
import 'package:movie_box/services/movie_services.dart';

final sl = GetIt.instance;

Future<void> init() async {
   sl.registerFactory(() => UpcomingMoviesCubit(movieServices: sl()));
  sl.registerFactory(() => MovieDetailCubit(movieServices: sl()));
  sl.registerFactory(() => SearchMoviesCubit(movieServices: sl()));

   sl.registerLazySingleton(() => MovieServices());
}
