import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/models/data_models/movie_detail.dart';
import 'package:movie_box/models/data_models/video.dart';
import 'package:movie_box/services/movie_services.dart';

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
  final MovieServices movieServices;

  MovieDetailCubit({required this.movieServices}) : super(MovieDetailInitial());

  Future<void> loadMovieDetail(int id) async {
    emit(MovieDetailLoading());

     final results = await Future.wait([
      movieServices.getMovieDetail(id),
      movieServices.getMovieVideos(id),
    ]);

    final detailResult =
        results[0] as dynamic;  
    final videoResult = results[1] as dynamic; 

     if (!detailResult.isSuccess || detailResult.movieDetail == null) {
      emit(
        MovieDetailError(detailResult.message ?? 'Failed to load movie detail'),
      );
      return;
    }

     List<Video> videos = [];
    if (videoResult.isSuccess && videoResult.results != null) {
      videos = videoResult.results!;
    }

    emit(
      MovieDetailLoaded(movieDetail: detailResult.movieDetail!, videos: videos),
    );
  }
}
