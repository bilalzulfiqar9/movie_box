import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/get_upcoming_movies.dart';
import '../../../../core/usecases/usecase.dart';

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
  final GetUpcomingMovies getUpcomingMovies;

  UpcomingMoviesCubit({required this.getUpcomingMovies})
    : super(UpcomingMoviesInitial());

  Future<void> loadUpcomingMovies() async {
    emit(UpcomingMoviesLoading());
    final result = await getUpcomingMovies(NoParams());
    result.fold(
      (failure) => emit(UpcomingMoviesError(failure.message)),
      (movies) => emit(UpcomingMoviesLoaded(movies)),
    );
  }
}
