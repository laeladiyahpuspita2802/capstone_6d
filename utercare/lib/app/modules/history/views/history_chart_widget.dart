import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:utercare/app/modules/history/controllers/history_controller.dart';

class HistoryChartWidget extends StatelessWidget {
  HistoryChartWidget({super.key});

  final HistoryController controller = Get.find<HistoryController>();

  @override
  Widget build(BuildContext context) {
    final data = controller.historyList;

    if (data.isEmpty) {
      return const Center(
        child: Text(
          "Belum ada data riwayat.",
          style: TextStyle(fontSize: 14),
        ),
      );
    }

    // Kelompokkan data berdasarkan tanggal (format: yyyy-MM-dd)
    final Map<String, int> dailyCounts = {};
    for (var item in data) {
      final dateKey = DateFormat('yyyy-MM-dd').format(item.timestamp);
      dailyCounts[dateKey] = (dailyCounts[dateKey] ?? 0) + 1;
    }

    // Urutkan tanggal
    final sortedDates = dailyCounts.keys.toList()..sort();

    // Konversi ke FlSpot untuk chart
    final List<FlSpot> spots = [];
    for (int i = 0; i < sortedDates.length; i++) {
      final count = dailyCounts[sortedDates[i]]!;
      spots.add(FlSpot(i.toDouble(), count.toDouble()));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Grafik Aktivitas Harian",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        AspectRatio(
          aspectRatio: 1.8,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: LineChart(
              LineChartData(
                minY: 0,
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: true),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      getTitlesWidget: (value, _) {
                        final index = value.toInt();
                        if (index >= 0 && index < sortedDates.length) {
                          final date = DateTime.parse(sortedDates[index]);
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              DateFormat('d MMM')
                                  .format(date), // Contoh: 12 Jul
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: true),
                gridData: FlGridData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    spots: spots,
                    barWidth: 3,
                    color: Colors.blue,
                    isStrokeCapRound: true,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.blue.withOpacity(0.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
