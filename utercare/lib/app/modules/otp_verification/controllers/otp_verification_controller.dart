import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../../routes/app_pages.dart';

class OtpVerificationController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  final otpControllers = List.generate(6, (_) => TextEditingController());
  final otpFocusNodes = List.generate(6, (_) => FocusNode());
  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  final otpController = TextEditingController();
  late String email;

  @override
  void onInit() {
    email = Get.arguments ?? '';
    super.onInit();
  }

  Future<void> verifyOtp() async {
    isLoading.value = true;
    final otp = otpController.text.trim();

    try {
      final response = await _apiService.verifyOtp(email, otp);
      if (response['status'] == 'success') {
        Get.snackbar('Sukses', 'OTP valid');
        Get.toNamed(Routes.RESET_PASSWORD, arguments: email);
      } else {
        Get.snackbar('Gagal', response['message'] ?? 'OTP salah');
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    otpController.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in otpFocusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}
