import 'dart:convert';

import 'package:ecommerce_app_frontend/data/api_exception.dart';
import 'package:ecommerce_app_frontend/utils/snakbar/snakbar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NetworkService {
  String _defaultContentType = 'application/json; charset=utf-8';
  static const Duration _timeoutDuration = Duration(seconds: 20);

  Future<dynamic> postApi({
    required String url,
    required Map<String, dynamic> body,
    required BuildContext context,
  }) async {
    print("my post api url is------------> $url");
    print("my post api body is------------> $body");
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": _defaultContentType},
      body: jsonEncode(body),
    );
    print('Response Status:----------> ${response.statusCode}');
    print('Response Body:----------> ${response.body}');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      try {
        final err = jsonDecode(response.body);
        throw Exception(err['error'] ?? 'Server error: ${response.statusCode}');
      } on InternetConnection {
        Utils.showSnackBar(
          'No internet connection, please try again later',
          context,
        );
      } on TimeoutRequest {
        Utils.showSnackBar('Request timed out. Please try again.', context);
      } on UnuthorizedException {
        Utils.showSnackBar('Unuthorized request.', context);
      } on BadException {
        Utils.showSnackBar('invild request.', context);
      } catch (error) {
        throw Exception(
          'Server error: ${response.statusCode} \n${response.body}',
        );
      }
    }
  }
}
