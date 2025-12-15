import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/profile/views/webview_screen.dart';
import 'package:utercare/app/routes/app_pages.dart';
import '../controllers/profile_controller.dart';
import 'package:utercare/app/modules/home/controllers/home_controller.dart';
import 'package:utercare/app/modules/home/views/home_view.dart';

class ProfileView extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Obx(() => _buildInfoTile(
                      icon: Icons.email,
                      label: controller.email.value,
                      onTap: () {},
                    )),
                const SizedBox(height: 10),
                _buildInfoTile(
                  icon: Icons.edit,
                  label: "Edit Profile",
                  onTap: () async {
                    final result =
                        await Get.toNamed('/editprofile', arguments: {
                      'username': controller.username.value,
                      'email': controller.email.value,
                    });
                    if (result == true) {
                      controller.loadUserData();
                    }
                  },
                ),
                const SizedBox(height: 10),
                _buildInfoTile(
                  icon: Icons.history,
                  label: "Riwayat Aktivitas Pengguna",
                  onTap: () => Get.toNamed(Routes.USER_ACTIVITY),
                ),
                const SizedBox(height: 10),
                _buildInfoTile(
                  icon: Icons.delete_outline,
                  label: "Hapus Akun",
                  onTap: () => _showDeleteConfirmation(controller),
                ),
                const SizedBox(height: 10),
                _buildInfoTile(
                  icon: Icons.logout,
                  label: "Log out",
                  onTap: () => controller.logout(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4DA0FF), Color(0xFF2D5FD8)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Obx(() => CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: FadeInImage.assetNetwork(
                    placeholder: 'assets/images/avatar_placeholder.png',
                    image: controller.avatarUrl.value,
                    fit: BoxFit.cover,
                    width: 80,
                    height: 80,
                    imageErrorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/images/avatar_placeholder.png',
                        fit: BoxFit.cover,
                        width: 80,
                        height: 80,
                      );
                    },
                  ),
                ),
              )),
          const SizedBox(height: 10),
          Obx(() => Text(
                controller.username.value.toUpperCase(),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )),
          const Text(
            "Your Profile",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4DA0FF), Color(0xFF2D5FD8)],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: const TextStyle(color: Colors.white)),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItemTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(ProfileController controller) {
    Get.defaultDialog(
      title: "Hapus Akun",
      content: const Text("Apakah kamu yakin ingin menghapus akun ini?"),
      textConfirm: "Hapus",
      textCancel: "Batal",
      confirmTextColor: Colors.white,
      buttonColor: Colors.blue.shade700,
      onConfirm: () {
        Get.back();
        controller.deleteProfile();
      },
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4DA0FF), Color(0xFF2D5FD8)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItemTile(
              icon: Icons.home,
              label: 'Home',
              onTap: () {
                Get.delete<ProfileController>();
                Get.put(HomeController());
                Get.offAll(() => const HomeView());
              },
            ),
            _buildNavItemTile(
              icon: Icons.web,
              label: 'Info',
              onTap: () {
                Get.to(() => const WebViewScreen(
                      url: 'https://prolaps-uteri.streamlit.app/',
                      title: 'Visualisasi Streamlit',
                    ));
              },
            ),
            _buildNavItemTile(
              icon: Icons.person,
              label: 'Profile',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
