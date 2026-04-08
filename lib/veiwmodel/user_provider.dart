import 'package:ecommerce_app_frontend/repository/post_api_repository/post_api_repository.dart';
import 'package:ecommerce_app_frontend/utils/constants/api_urls/api_urls.dart';
import 'package:ecommerce_app_frontend/utils/shared_prefrence/shared_prefrence.dart';
import 'package:ecommerce_app_frontend/view/app_screens/home_screens/home_screen.dart';
import 'package:ecommerce_app_frontend/view/authentication_screens/login_account_screen.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  final PostApiRepository _repo = PostApiRepository();
  final GetSharedPrefService _sharedPrefService = GetSharedPrefService();

  bool _loading = false;
  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  ///////// CREATE USER /////////
  Future<void> signUpFunction(
    Map<String, dynamic> data,
    BuildContext context,
  ) async {
    try {
      setLoading(true);

      final response = await _repo.postApiRepositoryFunction(
        data,
        "${ApiConstants.baseUrl}${ApiConstants.createUserUrl}",
        context,
      );

      setLoading(false);

      print("Signup response: $response");

      // Check if API success is true
      if (response['success'] == true) {
        String token = response['token'] ?? '';
        String userId = response['id'] ?? '';

        // Save token and userId
        await _sharedPrefService.saveAuthData(token: token, userId: userId);

        // Navigate to login screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginAccountScreen()),
        );
      } else {
        // API returned an error -> show message
        String message = response['message'] ?? 'Signup failed';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (e) {
      setLoading(false);
      // Network or unexpected error
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Signup failed: $e")));
    }
  }

  ///////// LOGIN USER /////////
  Future<void> loginFunction(
    Map<String, dynamic> data,
    BuildContext context,
  ) async {
    setLoading(true);
    try {
      print('Sending login request with data: $data');

      final response = await _repo.postApiRepositoryFunction(
        data,
        "${ApiConstants.baseUrl}${ApiConstants.loginUserUrl}",
        context,
      );
      print('Login response: $response');
      setLoading(false);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } catch (e) {
      setLoading(false);
      print('Login error: $e');
    }
  }
}
