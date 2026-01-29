import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/movie_detail.dart';
import '../repositories/movie_repository.dart';

class GetMovieDetail implements UseCase<MovieDetail, MovieDetailParams> {
  final MovieRepository repository;

  GetMovieDetail(this.repository);

  @override
  Future<Either<Failure, MovieDetail>> call(MovieDetailParams params) async {
    return await repository.getMovieDetail(params.id);
  }
}

class MovieDetailParams extends Equatable {
  final int id;
  const MovieDetailParams(this.id);
  @override
  List<Object> get props => [id];
}
