import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4DA0FF), Color(0xFF2D5FD8)],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 30.0, vertical: 60.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  Image.asset('assets/images/logo.png',
                      height: 200, width: 200),
                  const SizedBox(height: 12),
                  _buildTextField(controller.usernameController, 'Username',
                      Icons.person_outlined, controller.validateUsername),
                  const SizedBox(height: 20),
                  _buildTextField(controller.emailController, 'Email',
                      Icons.email_outlined, controller.validateEmail,
                      keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 20),
                  Obx(() => _buildPasswordField(
                      controller.passwordController,
                      'Password',
                      controller.isPasswordVisible.value,
                      controller.togglePasswordVisibility,
                      controller.validatePassword)),
                  const SizedBox(height: 20),
                  Obx(() => _buildPasswordField(
                      controller.confirmPasswordController,
                      'Konfirmasi Password',
                      controller.isPasswordVisible.value,
                      controller.togglePasswordVisibility,
                      controller.validateConfirmPassword)),
                  const SizedBox(height: 20),
                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : _buildRegisterButton()),
                  const SizedBox(height: 20),
                  // Divider with "ATAU"
                  Row(
                    children: const [
                      Expanded(
                        child:
                            Divider(color: Color.fromARGB(255, 219, 219, 219)),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          'or',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: Color(0xFFF5F5F5)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Google Sign-In Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: controller.googleLogin,
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                        child: Image.asset(
                          'assets/images/google_logo.png',
                          height: 30,
                          width: 30,
                        ),
                      ),
                      label: const Text(
                        'Sign up with Google',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already have an account? ',
                          style: TextStyle(color: Colors.white70)),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: const Text('Log in',
                            style: TextStyle(
                                color: Color(0xFFFDD835),
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      IconData icon, String? Function(String?)? validator,
      {TextInputType? keyboardType}) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          border: InputBorder.none,
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.black),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController controller,
    String hint,
    bool isVisible,
    VoidCallback onToggle,
    String? Function(String?)? validator,
  ) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: TextFormField(
        controller: controller,
        obscureText: !isVisible,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          border: InputBorder.none,
          hintText: hint,
          prefixIcon: const Icon(Icons.lock_outline, color: Colors.black),
          suffixIcon: IconButton(
            icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.black),
            onPressed: onToggle,
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildRegisterButton() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
          color: Colors.blue[300], borderRadius: BorderRadius.circular(10)),
      child: TextButton(
        onPressed: controller.register,
        child: const Text('Sign up',
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}
