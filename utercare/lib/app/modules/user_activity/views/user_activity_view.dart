import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/user_activity/controllers/user_activity_controller.dart';

class ActivityHistoryView extends StatelessWidget {
  const ActivityHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserActivityController>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Riwayat Aktivitas',
          style: TextStyle(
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
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: controller.filterByKeyword,
                decoration: InputDecoration(
                  hintText: 'Cari aktivitas (contoh: login, edit)...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) {
                        controller.filterByDate(picked);
                      }
                    },
                    icon: const Icon(Icons.date_range),
                    label: const Text('Filter Tanggal'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D5FD8),
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: controller.clearFilters,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset Filter'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D5FD8),
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Get.defaultDialog(
                        title: "Konfirmasi",
                        middleText: "Yakin ingin menghapus semua aktivitas?",
                        textConfirm: "Ya",
                        textCancel: "Batal",
                        confirmTextColor: Colors.white,
                        onConfirm: () {
                          Get.back();
                          controller.clearAllActivities();
                        },
                      );
                    },
                    icon: const Icon(Icons.delete),
                    label: const Text('Hapus Semua'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D5FD8),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(() {
                final list = controller.filteredActivities;
                if (list.isEmpty) {
                  return const Center(
                    child: Text("Tidak ada aktivitas yang cocok."),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final log = list[index];
                    return ListTile(
                      leading: const Icon(Icons.history,
                          color: Color(0xFF2D5FD8)),
                      title: Text(log.action),
                      subtitle: Text(log.timestamp.toLocal().toString()),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
