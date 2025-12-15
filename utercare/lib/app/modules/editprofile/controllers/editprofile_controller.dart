import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/storage_service.dart';
import '../../profile/controllers/profile_controller.dart';

class EditProfileController extends GetxController {
  late TextEditingController usernameController;
  late TextEditingController emailController;

  final StorageService _storageService = Get.find<StorageService>();
  final ProfileController _profileController = Get.find<ProfileController>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments ?? {};
    final username = args['username'] ?? _storageService.getUsername() ?? '';
    final email = args['email'] ?? _storageService.getUserEmail() ?? '';

    usernameController = TextEditingController(text: username);
    emailController = TextEditingController(text: email);
  }

  @override
  void onClose() {
    usernameController.dispose();
    emailController.dispose();
    super.onClose();
  }

  void updateProfile() async {
    final updatedUsername = usernameController.text.trim();
    final updatedEmail = emailController.text.trim();

    if (updatedUsername.isEmpty || updatedEmail.isEmpty) {
      Get.snackbar(
        "Error",
        "Username dan Email tidak boleh kosong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    await _profileController.updateProfile(updatedUsername, updatedEmail);
    Get.back(result: true);
  }
}
