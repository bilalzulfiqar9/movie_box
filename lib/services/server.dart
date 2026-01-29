import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/material.dart';
import 'package:movie_box/utils/constants/api_constants.dart';
import 'package:movie_box/utils/helper_functions.dart';

enum ApiType { get, post, put, patch, delete }

class Server {
  Server._();
  static Future<Response> get(
    String url, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) {
    return _call(
      url,
      apiType: ApiType.get,
      headers: headers,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> post(
    String url, {
    Map<String, String>? headers,
    dynamic data,
    CancelToken? cancelToken,
  }) {
    return _call(
      url,
      apiType: ApiType.post,
      data: data,
      headers: headers,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> put(
    String url, {
    Map<String, String>? headers,
    dynamic data,
    CancelToken? cancelToken,
  }) {
    return _call(
      url,
      apiType: ApiType.put,
      data: data,
      headers: headers,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> patch(
    String url, {
    Map<String, String>? headers,
    dynamic data,
    CancelToken? cancelToken,
  }) {
    return _call(
      url,
      apiType: ApiType.patch,
      data: data,
      headers: headers,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> delete(
    String url, {
    Map<String, String>? headers,
    dynamic data,
    CancelToken? cancelToken,
  }) {
    return _call(
      url,
      apiType: ApiType.delete,
      data: data,
      headers: headers,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> _call(
    String url, {
    required ApiType apiType,
    dynamic data,
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    if (await isInternetAvailable()) {
      try {
        final dio = Dio();

        dio.options.baseUrl = getServerBaseUrl();
        dio.httpClientAdapter = IOHttpClientAdapter(
          createHttpClient: () {
            final client = HttpClient();
            client.badCertificateCallback = (cert, host, port) => true;
            return client;
          },
        );
        if (headers != null) {
          for (final String key in headers.keys) {
            dio.options.headers[key] = headers[key];
          }
        }

        dio.options.headers['Accept'] = 'application/json';

         Map<String, dynamic> params = queryParameters ?? {};
        params['api_key'] = ApiConstants.apiKey;

        debugPrint('server: ${dio.options.baseUrl}$url');

        final Response response;
        switch (apiType) {
          case ApiType.get:
            response = await dio.get(
              url,
              queryParameters: params,
              cancelToken: cancelToken,
            );
          case ApiType.post:
            response = await dio.post(
              url,
              data: data,
              queryParameters: params,
              cancelToken: cancelToken,
            );
          case ApiType.put:
            response = await dio.put(
              url,
              data: data,
              queryParameters: params,
              cancelToken: cancelToken,
            );
          case ApiType.delete:
            response = await dio.delete(
              url,
              data: data,
              queryParameters: params,
              cancelToken: cancelToken,
            );
          case ApiType.patch:
            response = await dio.patch(
              url,
              data: data,
              queryParameters: params,
              cancelToken: cancelToken,
            );
        }
        return response;
      } catch (e) {
        if (e is DioException) {
         }
        rethrow;
      }
    } else {
      throw "Check your internet connection";
    }
  }
}
