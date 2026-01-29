import 'package:equatable/equatable.dart';

class MovieDetail extends Equatable {
  final int id;
  final String title;
  final String posterPath;
  final String backdropPath;
  final String overview;
  final String releaseDate;
  final List<String> genres;
  final int runtime;
  final double voteAverage;

  const MovieDetail({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.overview,
    required this.releaseDate,
    required this.genres,
    required this.runtime,
    required this.voteAverage,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    posterPath,
    backdropPath,
    overview,
    releaseDate,
    genres,
    runtime,
    voteAverage,
  ];
}
