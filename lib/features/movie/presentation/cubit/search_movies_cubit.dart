import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/search_movies.dart';

abstract class SearchMoviesState extends Equatable {
  const SearchMoviesState();
  @override
  List<Object> get props => [];
}

class SearchMoviesInitial extends SearchMoviesState {}

class SearchMoviesLoading extends SearchMoviesState {}

class SearchMoviesLoaded extends SearchMoviesState {
  final List<Movie> movies;
  const SearchMoviesLoaded(this.movies);
  @override
  List<Object> get props => [movies];
}

class SearchMoviesError extends SearchMoviesState {
  final String message;
  const SearchMoviesError(this.message);
  @override
  List<Object> get props => [message];
}

class SearchMoviesCubit extends Cubit<SearchMoviesState> {
  final SearchMovies searchMovies;

  SearchMoviesCubit({required this.searchMovies})
    : super(SearchMoviesInitial());

  Future<void> search(String query) async {
    if (query.isEmpty) {
      emit(SearchMoviesInitial());
      return;
    }
    emit(SearchMoviesLoading());
    final result = await searchMovies(SearchMoviesParams(query));
    result.fold(
      (failure) => emit(SearchMoviesError(failure.message)),
      (movies) => emit(SearchMoviesLoaded(movies)),
    );
  }
}
