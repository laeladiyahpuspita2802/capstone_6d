import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/latihanrekomendasi/controllers/latihan_rekomendasi_controller.dart';
import 'package:utercare/app/routes/app_pages.dart';

class LatihanRekomendasiView extends StatelessWidget {
  final controller = Get.put(LatihanRekomendasiController());
  final String tingkat = Get.arguments ?? 'aman';

  @override
  Widget build(BuildContext context) {
    controller.fetchGerakan(tingkat);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Rekomendasi Latihan ($tingkat)',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF007AFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.gerakanList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: controller.gerakanList.length,
          itemBuilder: (_, index) {
            final item = controller.gerakanList[index];
            final title = item['title'] ?? 'Tanpa Judul';

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: GestureDetector(
                onTap: () {
                  Get.toNamed(
                    Routes.DETEKSI,
                    arguments: {
                      'title': item['title'],
                      'subtitle': item['subtitle'],
                      'youtube_link': item['youtube_link'],
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
