import 'package:movie_box/models/api_responses/base_api_response.dart';
import 'package:movie_box/models/data_models/video.dart';

class GetVideosApiResponse extends BaseApiResponse {
  List<Video>? _results;

  List<Video>? get results => _results;

  GetVideosApiResponse({super.message, super.status, List<Video>? results}) {
    _results = results;
  }

  GetVideosApiResponse.fromJson(dynamic json) : super.fromJson(json) {
    Map<String, dynamic>? dataMap;
    if (json is Map<String, dynamic>) {
      dataMap = json;
    } else if (hasData(json)) {
      dataMap = json.data as Map<String, dynamic>;
    }

    if (dataMap != null && dataMap['results'] != null) {
      _results = (dataMap['results'] as List)
          .map((e) => Video.fromJson(e))
          .toList();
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
