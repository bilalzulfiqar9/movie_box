import 'package:movie_box/models/api_responses/base_api_response.dart';
import 'package:movie_box/models/data_models/movie_detail.dart';

class GetMovieDetailApiResponse extends BaseApiResponse {
  MovieDetail? _movieDetail;

  MovieDetail? get movieDetail => _movieDetail;

  GetMovieDetailApiResponse({
    super.message,
    super.status,
    MovieDetail? movieDetail,
  }) {
    _movieDetail = movieDetail;
  }

  GetMovieDetailApiResponse.fromJson(dynamic json) : super.fromJson(json) {
    Map<String, dynamic>? dataMap;
    if (json is Map<String, dynamic>) {
      dataMap = json;
    } else if (hasData(json)) {
      dataMap = json.data as Map<String, dynamic>;
    }

    if (dataMap != null && dataMap['id'] != null) {
      _movieDetail = MovieDetail.fromJson(dataMap);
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
