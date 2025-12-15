import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart'; // Make sure this import is here
import 'package:utercare/app/routes/app_pages.dart';

class HomeController extends GetxController {
  final box = GetStorage();

  // Navigation methods
  void navigateToArticleDetail(int articleId) {
    Get.toNamed(Routes.ARTICLEDETAILS, arguments: articleId);
  }

  void navigateToArticles() {
    Get.toNamed(Routes.ARTICLES);
  }

  void navigateToUterScan() {
    Get.toNamed(Routes.UTERSCAN);
  }

  void navigateToLatihan() {
    Get.toNamed(Routes.LATIHAN);
  }

  void navigateToHistory() {
    Get.toNamed(Routes.HISTORY);
  }

  void navigateToHome() {
    Get.toNamed(Routes.HOME);
  }

  void navigateToProfile() {
    Get.toNamed(Routes.PROFILE);
  }

  void logout() {
    box.remove('token');
    box.remove('username');
    box.remove('user_email');

    // Show a Snackbar confirming logout
    Get.snackbar(
      'Logged Out',
      'You have been logged out successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // Redirect to Login screen
    Get.offAllNamed(Routes.LOGIN);
  }
}
