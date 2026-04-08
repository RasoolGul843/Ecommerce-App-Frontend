import 'package:ecommerce_app_frontend/data/network/network_api_services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PostApiRepository {
  final NetworkService _networkService = NetworkService();

  ///////////////////----------- post api repository with data and url ---------///////////////
  Future<dynamic> postApiRepositoryFunction(
    dynamic data,
    String url,
    BuildContext context,
  ) async {
    try {
      if (kDebugMode) {
        print("POST URL ----> $url");
        print("Post payload: $data");
      }

      final response = await _networkService.postApi(
        url: url,
        body: data,
        context: context,
      );

      print("Response: ${response.toString()}");

      return response;
    } catch (e) {
      debugPrint("error in post Api Repository ---------------------> $e");
      rethrow;
    }
  }
}
