import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/movie.dart';
import '../entities/movie_detail.dart';
import '../entities/video.dart';

abstract class MovieRepository {
  Future<Either<Failure, List<Movie>>> getUpcomingMovies();
  Future<Either<Failure, MovieDetail>> getMovieDetail(int id);
  Future<Either<Failure, List<Video>>> getMovieVideos(int id);
  Future<Either<Failure, List<Movie>>> searchMovies(String query);
}
