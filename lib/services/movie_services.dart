import 'package:dio/dio.dart';
import 'package:movie_box/models/api_responses/get_movie_detail_api_response.dart';
import 'package:movie_box/models/api_responses/get_movies_api_response.dart';
import 'package:movie_box/models/api_responses/get_videos_api_response.dart';
import 'package:movie_box/services/server.dart';

class MovieServices {
  Future<GetMoviesApiResponse> getUpcomingMovies() async {
    try {
      final response = await Server.get('/movie/upcoming');
      return GetMoviesApiResponse.fromJson(response);
    } catch (e) {
      if (e is DioException) {
        if (e.response != null) {
          return GetMoviesApiResponse.fromJson(e.response);
        }
        return GetMoviesApiResponse(message: e.message);
      }
      return GetMoviesApiResponse(message: e.toString());
    }
  }

  Future<GetMovieDetailApiResponse> getMovieDetail(int id) async {
    try {
      final response = await Server.get('/movie/$id');
      return GetMovieDetailApiResponse.fromJson(response);
    } catch (e) {
      if (e is DioException) {
        if (e.response != null) {
          return GetMovieDetailApiResponse.fromJson(e.response);
        }
        return GetMovieDetailApiResponse(message: e.message);
      }
      return GetMovieDetailApiResponse(message: e.toString());
    }
  }

  Future<GetVideosApiResponse> getMovieVideos(int id) async {
    try {
      final response = await Server.get('/movie/$id/videos');
      return GetVideosApiResponse.fromJson(response);
    } catch (e) {
      if (e is DioException) {
        if (e.response != null) {
          return GetVideosApiResponse.fromJson(e.response);
        }
        return GetVideosApiResponse(message: e.message);
      }
      return GetVideosApiResponse(message: e.toString());
    }
  }

  Future<GetMoviesApiResponse> searchMovies(String query) async {
    try {
      final response = await Server.get(
        '/search/movie',
        queryParameters: {'query': query},
      );
      return GetMoviesApiResponse.fromJson(response);
    } catch (e) {
      if (e is DioException) {
        if (e.response != null) {
          return GetMoviesApiResponse.fromJson(e.response);
        }
        return GetMoviesApiResponse(message: e.message);
      }
      return GetMoviesApiResponse(message: e.toString());
    }
  }
}
