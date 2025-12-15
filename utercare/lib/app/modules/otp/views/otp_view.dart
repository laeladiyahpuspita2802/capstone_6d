import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/otp_controller.dart';

class OtpView extends GetView<OtpController> {
  @override
  Widget build(BuildContext context) {
    final email = controller.email.value; // pastikan email sudah di-set
    const otpLength = OtpController.otpLength;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F6FF), // biru muda
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.lock_outline, size: 64, color: Colors.lightBlue),
              const SizedBox(height: 16),
              Text(
                'Masukkan Kode OTP',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Kode OTP telah dikirim ke:\n$email',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              Form(
                key: controller.otpFormKey,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(otpLength, (index) {
                    return SizedBox(
                      width: 45,
                      child: TextFormField(
                          controller: controller.otpControllers[index],
                          focusNode: controller.otpFocusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          style: const TextStyle(fontSize: 20),
                          decoration: const InputDecoration(
                            counterText: '',
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.grey),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blueAccent),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                            ),
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty && index < otpLength - 1) {
                              if (!controller
                                  .otpFocusNodes[index + 1].hasFocus) {
                                FocusScope.of(context).requestFocus(
                                    controller.otpFocusNodes[index + 1]);
                              }
                            } else if (value.isEmpty && index > 0) {
                              if (!controller
                                  .otpFocusNodes[index - 1].hasFocus) {
                                FocusScope.of(context).requestFocus(
                                    controller.otpFocusNodes[index - 1]);
                              }
                            }

                            final allFilled = controller.otpControllers
                                .every((ctrl) => ctrl.text.trim().isNotEmpty);
                            if (allFilled && !controller.isLoading.value) {
                              Future.delayed(const Duration(milliseconds: 300),
                                  () {
                                final otpCode = controller.otpControllers
                                    .map((ctrl) => ctrl.text.trim())
                                    .join();
                                controller.otpController.text = otpCode;
                                controller.verifyEmail(email);
                              });
                            }
                            ;
                          }),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 32),
              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : () {
                              final otpCode = controller.otpControllers
                                  .map((ctrl) => ctrl.text.trim())
                                  .join();
                              controller.otpController.text = otpCode;
                              controller.verifyEmail(email);
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[300],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'Verifikasi Kode OTP',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
