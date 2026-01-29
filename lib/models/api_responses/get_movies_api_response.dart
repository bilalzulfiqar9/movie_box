import 'package:movie_box/models/api_responses/base_api_response.dart';
import 'package:movie_box/models/data_models/movie.dart';

class GetMoviesApiResponse extends BaseApiResponse {
  List<Movie>? _results;
  int? _page;
  int? _totalPages;
  int? _totalResults;

  List<Movie>? get results => _results;
  int? get page => _page;
  int? get totalPages => _totalPages;
  int? get totalResults => _totalResults;

  GetMoviesApiResponse({super.message, List<Movie>? results}) {
    _results = results;
  }

  GetMoviesApiResponse.fromJson(dynamic json) : super.fromJson(json) {
 
    Map<String, dynamic>? dataMap;
    if (json is Map<String, dynamic>) {
      dataMap = json;
    } else if (hasData(json)) {
      dataMap = json.data as Map<String, dynamic>;
    }

    if (dataMap != null) {
      if (dataMap['results'] != null) {
        _results = (dataMap['results'] as List)
            .map((e) => Movie.fromJson(e))
            .toList();
      }
      _page = dataMap['page'];
      _totalPages = dataMap['total_pages'];
      _totalResults = dataMap['total_results'];
    }
  }

  bool hasattr(dynamic obj, String prop) {
     try {
      return (obj as dynamic).data != null;
    } catch (_) {
      return false;
    }
  }

  bool hasData(dynamic obj) {
    try {
      return (obj as dynamic).data != null;
    } catch (_) {
      return false;
    }
  }
}
