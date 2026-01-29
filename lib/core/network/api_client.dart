import 'package:dio/dio.dart';
import '../utils/constants.dart';

class ApiClient {
  final Dio dio;

  ApiClient({required this.dio}) {
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.queryParameters = {'api_key': ApiConstants.apiKey};
    dio.options.connectTimeout = const Duration(seconds: 5);
    dio.options.receiveTimeout = const Duration(seconds: 3);
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException error) {
    // We can map Dio errors to our own types here if needed
    // For now rethrowing or returning a generic exception
    return Exception(error.message);
  }
}
