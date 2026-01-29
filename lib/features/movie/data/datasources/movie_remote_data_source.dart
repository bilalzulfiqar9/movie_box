import '../../../../core/network/api_client.dart';
import '../../../../core/error/failures.dart';
import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../models/video_model.dart';
import 'package:dio/dio.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getUpcomingMovies();
  Future<MovieDetailModel> getMovieDetail(int id);
  Future<List<VideoModel>> getMovieVideos(int id);
  Future<List<MovieModel>> searchMovies(String query);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final ApiClient client;

  MovieRemoteDataSourceImpl({required this.client});

  @override
  Future<List<MovieModel>> getUpcomingMovies() async {
    try {
      final response = await client.get('/movie/upcoming');
      if (response.statusCode == 200) {
        final List results = response.data['results'];
        return results.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw const ServerFailure('Failed to load upcoming movies');
      }
    } on DioException {
      throw const ServerFailure('Failed to communicate with server');
    }
  }

  @override
  Future<MovieDetailModel> getMovieDetail(int id) async {
    try {
      final response = await client.get('/movie/$id');
      if (response.statusCode == 200) {
        return MovieDetailModel.fromJson(response.data);
      } else {
        throw const ServerFailure('Failed to load movie details');
      }
    } on DioException {
      throw const ServerFailure('Failed to communicate with server');
    }
  }

  @override
  Future<List<VideoModel>> getMovieVideos(int id) async {
    try {
      final response = await client.get('/movie/$id/videos');
      if (response.statusCode == 200) {
        final List results = response.data['results'];
        return results.map((e) => VideoModel.fromJson(e)).toList();
      } else {
        throw const ServerFailure('Failed to load movie videos');
      }
    } on DioException {
      throw const ServerFailure('Failed to communicate with server');
    }
  }

  @override
  Future<List<MovieModel>> searchMovies(String query) async {
    try {
      final response = await client.get(
        '/search/movie',
        queryParameters: {'query': query},
      );
      if (response.statusCode == 200) {
        final List results = response.data['results'];
        return results.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        throw const ServerFailure('Failed to search movies');
      }
    } on DioException {
      throw const ServerFailure('Failed to communicate with server');
    }
  }
}
