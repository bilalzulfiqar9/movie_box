import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/movie_detail.dart';
import '../../domain/entities/video.dart';
import '../../domain/usecases/get_movie_detail.dart';
import '../../domain/usecases/get_movie_videos.dart';

abstract class MovieDetailState extends Equatable {
  const MovieDetailState();
  @override
  List<Object> get props => [];
}

class MovieDetailInitial extends MovieDetailState {}

class MovieDetailLoading extends MovieDetailState {}

class MovieDetailLoaded extends MovieDetailState {
  final MovieDetail movieDetail;
  final List<Video> videos;

  const MovieDetailLoaded({required this.movieDetail, required this.videos});

  @override
  List<Object> get props => [movieDetail, videos];
}

class MovieDetailError extends MovieDetailState {
  final String message;
  const MovieDetailError(this.message);
  @override
  List<Object> get props => [message];
}

class MovieDetailCubit extends Cubit<MovieDetailState> {
  final GetMovieDetail getMovieDetail;
  final GetMovieVideos getMovieVideos;

  MovieDetailCubit({required this.getMovieDetail, required this.getMovieVideos})
    : super(MovieDetailInitial());

  Future<void> loadMovieDetail(int id) async {
    emit(MovieDetailLoading());
    final detailResult = await getMovieDetail(MovieDetailParams(id));
    final videoResult = await getMovieVideos(MovieDetailParams(id));

    detailResult.fold((failure) => emit(MovieDetailError(failure.message)), (
      detail,
    ) {
      videoResult.fold(
        (failure) => emit(
          MovieDetailLoaded(movieDetail: detail, videos: const []),
        ), // Ignore video failure? Or show error? Better to show detail at least.
        (videos) =>
            emit(MovieDetailLoaded(movieDetail: detail, videos: videos)),
      );
    });
  }
}
