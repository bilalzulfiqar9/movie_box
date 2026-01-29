import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/models/data_models/movie.dart';
import 'package:movie_box/services/movie_services.dart';

abstract class UpcomingMoviesState extends Equatable {
  const UpcomingMoviesState();
  @override
  List<Object> get props => [];
}

class UpcomingMoviesInitial extends UpcomingMoviesState {}

class UpcomingMoviesLoading extends UpcomingMoviesState {}

class UpcomingMoviesLoaded extends UpcomingMoviesState {
  final List<Movie> movies;
  const UpcomingMoviesLoaded(this.movies);
  @override
  List<Object> get props => [movies];
}

class UpcomingMoviesError extends UpcomingMoviesState {
  final String message;
  const UpcomingMoviesError(this.message);
  @override
  List<Object> get props => [message];
}

class UpcomingMoviesCubit extends Cubit<UpcomingMoviesState> {
  final MovieServices movieServices;

  UpcomingMoviesCubit({required this.movieServices})
    : super(UpcomingMoviesInitial());

  Future<void> loadUpcomingMovies() async {
    emit(UpcomingMoviesLoading());
    final result = await movieServices.getUpcomingMovies();
    if (result.isSuccess && result.results != null) {
      emit(UpcomingMoviesLoaded(result.results!));
    } else {
      emit(UpcomingMoviesError(result.message ?? 'Unknown error'));
    }
  }
}
