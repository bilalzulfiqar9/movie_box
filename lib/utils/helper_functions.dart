import 'dart:io';
import 'package:flutter/material.dart';
import 'package:movie_box/utils/constants/api_constants.dart';

void hideKeyBoard() {
  FocusManager.instance.primaryFocus?.unfocus();
}

Future<bool> isInternetAvailable() async {
  try {
    final result = await InternetAddress.lookup('www.google.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException catch (_) {
     debugPrint('Check your internet connection');
    return false;
  }
}

String getServerBaseUrl() {
   return ApiConstants.productionBaseUrl;
}
