import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/home/controllers/home_controller.dart';
import 'package:utercare/app/modules/profile/views/webview_screen.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 70),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Selamat Datang, di Aplikasi UterCare',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C3A32),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Kami siap membantu",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4C3A32),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildMenuCard(
                      image: 'assets/images/scan.png',
                      title: 'UterScan',
                      subtitle: 'Mulai Deteksi Prolaps',
                      onTap: controller.navigateToUterScan,
                      imageLeft: true,
                    ),
                    const SizedBox(height: 10),
                    _buildMenuCard(
                      image: 'assets/images/yogaharian.png',
                      title: 'Latihan',
                      subtitle: 'Mulai Latihan Yoga',
                      onTap: controller.navigateToLatihan,
                      imageLeft: false,
                    ),
                    const SizedBox(height: 10),
                    _buildMenuCard(
                      image: 'assets/images/history.png',
                      title: 'History',
                      subtitle: 'Lihat Riwayat Deteksi',
                      onTap: controller.navigateToHistory,
                      imageLeft: true,
                    ),
                    const SizedBox(height: 10),
                    _buildMenuCard(
                      image: 'assets/images/article.png',
                      title: 'Artikel Prolaps Uteri',
                      subtitle: 'Informasi & Edukasi',
                      onTap: controller.navigateToArticles,
                      imageLeft: false,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(controller),
    );
  }

  Widget _buildBottomBar(HomeController controller) {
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
            _buildNavBarItem(
              icon: Icons.home,
              label: 'Home',
              isSelected: true,
              onTap: () {},
            ),
            _buildInfoTile(
              icon: Icons.web,
              label: 'Info',
              onTap: () {
                Get.to(() => const WebViewScreen(
                      url: 'https://prolaps-uteri.streamlit.app/',
                      title: 'Visualisasi Streamlit',
                    ));
              },
            ),
            _buildNavBarItem(
              icon: Icons.person,
              label: 'Profile',
              isSelected: false,
              onTap: controller.navigateToProfile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String image,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool imageLeft,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 130,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: imageLeft
              ? _buildCardContent(image, title, subtitle, isImageLeft: true)
              : _buildCardContent(image, title, subtitle, isImageLeft: false),
        ),
      ),
    );
  }

  List<Widget> _buildCardContent(String image, String title, String subtitle,
      {required bool isImageLeft}) {
    final imageWidget = Expanded(
      flex: 2,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          height: double.infinity,
        ),
      ),
    );

    final textWidget = Expanded(
      flex: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4C3A32),
              ),
            ),
            const SizedBox(height: 8),
            if (subtitle.isNotEmpty)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue.shade700,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return isImageLeft ? [imageWidget, textWidget] : [textWidget, imageWidget];
  }

  Widget _buildNavBarItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.white : Colors.white70),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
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
}
