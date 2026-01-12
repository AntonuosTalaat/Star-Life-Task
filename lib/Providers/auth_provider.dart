import 'package:flutter/material.dart';

import '../Services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  String? token;
  String? errorMessage;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      token = await ApiService.login(
        email: email,
        password: password,
      );
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
