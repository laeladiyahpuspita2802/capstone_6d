import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:utercare/app/data/services/storage_service.dart';
import 'package:utercare/app/modules/otp/controllers/otp_controller.dart';
import '../../../data/services/api_service.dart';
import '../../../routes/app_pages.dart';

class RegisterController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final StorageService _storageService = Get.find<StorageService>();
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final isPasswordVisible = false.obs;

  final formKey = GlobalKey<FormState>();

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  String? validateUsername(String? value) =>
      value == null || value.isEmpty ? 'Username tidak boleh kosong' : null;

  String? validateEmail(String? value) =>
      value == null || value.isEmpty ? 'Email tidak boleh kosong' : null;

  String? validatePassword(String? value) =>
      value == null || value.isEmpty ? 'Password tidak boleh kosong' : null;

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Konfirmasi password tidak boleh kosong';
    if (value != passwordController.text) return 'Konfirmasi password tidak cocok';
    return null;
  }

  Future<void> register() async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      errorMessage.value = '';

      try {
        final response = await _apiService.register(
          usernameController.text,
          emailController.text,
          passwordController.text,
          confirmPasswordController.text,
        );

        if (response['status'] == 'success') {
          final otpCtrl = Get.put(OtpController());
          otpCtrl.email.value = emailController.text;

          Get.toNamed(Routes.OTP); // ⬅️ ke halaman OTP
        } else {
          errorMessage.value = response['message'] ?? 'Pendaftaran gagal';
          Get.snackbar('Error', errorMessage.value,
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.red,
              colorText: Colors.white);
        }
      } catch (e) {
        errorMessage.value = 'Terjadi kesalahan: $e';
        Get.snackbar('Exception', errorMessage.value,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      } finally {
        isLoading.value = false;
      }
    }
  }
  /// --- Fungsi Login dengan Google OAuth ---
  Future<void> googleLogin() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User batal login
        isLoading.value = false;
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final String? idToken = googleAuth.idToken;
      final String email = googleUser.email;

      if (idToken == null) {
        errorMessage.value = 'Gagal mendapatkan token dari Google';
        Get.snackbar(
          'Error',
          errorMessage.value,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        isLoading.value = false;
        return;
      }

      // Kirim token dan email ke backend untuk autentikasi
      final response = await _apiService.googleLogin(email, idToken);

      if (response['status'] == 'success' && response['token'] != null) {
        await _storageService.setToken(response['token']);
        await _storageService.setUserEmail(email);

        Get.snackbar(
          'Success',
          'Login dengan Google berhasil',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAllNamed(Routes.HOME);
      } else {
        errorMessage.value = response['message'] ?? 'Login Google gagal';
        Get.snackbar(
          'Error',
          errorMessage.value,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      errorMessage.value = 'Error Google Sign-In: ${e.toString()}';
      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
