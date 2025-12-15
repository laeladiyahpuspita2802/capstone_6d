import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/history/controllers/history_controller.dart';
import 'package:utercare/app/modules/history/views/history_chart_widget.dart';
import 'package:intl/intl.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          automaticallyImplyLeading: true,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'History',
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
      ),
      body: Obx(() {
        if (controller.historyList.isEmpty) {
          return const Center(child: Text('Belum ada riwayat.'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Grafik di atas
              SizedBox(
                height: 250,
                child: HistoryChartWidget(),
              ),

              const SizedBox(height: 16),
              const Divider(thickness: 1),
              const SizedBox(height: 8),

              const Text(
                "Detail Riwayat Aktivitas",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),

              // History list di bawah grafik
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.historyList.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = controller.historyList[index];
                  return ListTile(
                    leading: const Icon(Icons.access_time),
                    title: Text(item.label),
                    subtitle: Text(
                      DateFormat('dd MMM yyyy • HH:mm').format(item.timestamp),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.clearHistory,
        child: const Icon(Icons.delete),
        tooltip: 'Hapus Riwayat',
      ),
    );
  }
}
