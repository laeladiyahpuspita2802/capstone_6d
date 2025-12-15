import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../../routes/app_pages.dart';

class OtpController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  static const int otpLength = 6;
  final otpControllers =
      List.generate(otpLength, (_) => TextEditingController());
  final otpFocusNodes = List.generate(otpLength, (_) => FocusNode());
  final otpController = TextEditingController(); // untuk menyimpan OTP gabungan
  final email = ''.obs;
  final otpFormKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onClose() {
    for (var ctrl in otpControllers) {
      ctrl.dispose();
    }
    for (var node in otpFocusNodes) {
      node.dispose();
    }
    otpController.dispose();
    super.onClose();
  }

  Future<void> verifyEmail(String email) async {
    isLoading.value = true;

    try {
      final otpCode = otpControllers.map((c) => c.text.trim()).join();
      final response = await _apiService.verifyEmail(email, otpCode);

      if (response['status'] == 'success') {
        Get.snackbar('Berhasil', 'Email berhasil diverifikasi',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
        Get.offAllNamed(Routes.LOGIN);
      } else {
        errorMessage.value = response['message'] ?? 'Verifikasi gagal';
        Get.snackbar('Gagal', errorMessage.value,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
