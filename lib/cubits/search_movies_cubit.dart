import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/models/data_models/movie.dart';
import 'package:movie_box/services/movie_services.dart';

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
  final MovieServices movieServices;

  SearchMoviesCubit({required this.movieServices})
    : super(SearchMoviesInitial());

  Future<void> search(String query) async {
    if (query.isEmpty) {
      emit(SearchMoviesInitial());
      return;
    }
    emit(SearchMoviesLoading());
    final result = await movieServices.searchMovies(query);
    if (result.isSuccess && result.results != null) {
      emit(SearchMoviesLoaded(result.results!));
    } else {
      emit(SearchMoviesError(result.message ?? 'Unknown error'));
    }
  }
}
