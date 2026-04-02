import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/services/apis/local/secure_storage_service.dart';

class ProfileProvider extends ChangeNotifier {
  String name = "";
  String email = "";
  bool isLoading = false;
  Future<void> loadUserData() async {
    isLoading = true;
    notifyListeners();
    name = await SecureStorageService.instance.getName() ?? "";
    email = await SecureStorageService.instance.getEmail() ?? "";
    isLoading = false;
    notifyListeners();
  }
}
