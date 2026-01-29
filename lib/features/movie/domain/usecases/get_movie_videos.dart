import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/video.dart';
import '../repositories/movie_repository.dart';
import 'get_movie_detail.dart';

class GetMovieVideos implements UseCase<List<Video>, MovieDetailParams> {
  final MovieRepository repository;

  GetMovieVideos(this.repository);

  @override
  Future<Either<Failure, List<Video>>> call(MovieDetailParams params) async {
    return await repository.getMovieVideos(params.id);
  }
}
