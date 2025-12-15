import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/uterscan/controllers/uterscan_controller.dart';

class UterscanView extends StatelessWidget {
  final controller = Get.put(UterscanController());

  Widget buildDropdown(String label, RxString value, List<String> options) {
    return Obx(() => DropdownButtonFormField<String>(
          value: value.value.isEmpty ? null : value.value,
          items: options
              .map((e) => DropdownMenuItem<String>(
                    value: e,
                    child: Text(e),
                  ))
              .toList(),
          onChanged: (val) => value.value = val!,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
          ),
        ));
  }

  Widget buildSection(String title, List<Widget> fields) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blueAccent,
          ),
        ),
        const SizedBox(height: 8),
        ...fields
            .map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: e,
                ))
            .toList(),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              Container(
                height: 60,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4DA0FF), Color(0xFF2D5FD8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Get.back(),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Form Risiko Prolaps Uteri',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Formulir ini bertujuan untuk membantu Anda mengenali berbagai faktor yang dapat memengaruhi risiko serta tingkat keparahan prolaps uteri. Silahkan isi data di bawah ini dengan lengkap agar hasil analisisnya bisa memberikan rekomendasi yang tepat.',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: buildSection("Profil Ibu", [
                            buildDropdown('Paritas', controller.paritas,
                                ['Nulipara', 'Primipara', 'Multipara']),
                            buildDropdown(
                                'Usia ibu (tahun)',
                                controller.usiaIbu,
                                ['<20 tahun', '20-35 tahun', '>35 tahun']),
                            buildDropdown(
                                'Indeks massa tubuh (IMT) sebelum kehamilan',
                                controller.imt,
                                ['Normal', 'Overweight', 'Obese']),
                          ]),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: buildSection("Kehamilan & Persalinan", [
                            buildDropdown(
                                'Kenaikan berat badan selama hamil (kg)',
                                controller.kenaikanBB, [
                              'Normal (<8 kg)',
                              'Kurang (8-15 kg)',
                              'Lebih (>15 kg)'
                            ]),
                            buildDropdown(
                                'Jenis persalinan',
                                controller.jenisPersalinan,
                                ['Spontan', 'Vakum ekstraksi']),
                            buildDropdown(
                                'Lama kala I persalinan (jam)',
                                controller.kalaI,
                                ['<8 jam', '8-18 jam', '>18 jam']),
                            buildDropdown('Lama kala II (menit)',
                                controller.kalaII, ['<30 menit', '>30 menit']),
                            buildDropdown('Berat lahir bayi (gram)',
                                controller.beratBayi, [
                              'Normal',
                              'Kurang (<2.500 gram)',
                              'Lebih (>3.225gram)'
                            ]),
                          ]),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: buildSection("Pasca Persalinan", [
                            buildDropdown(
                                'Panjang genital hiatus/gh (cm)',
                                controller.genitalHiatus,
                                ['Normal', 'Lebar (>3,75 cm)']),
                            buildDropdown(
                                'Panjang perineal body/ pb (cm)',
                                controller.perinealBody,
                                ['Normal', 'Pendek (<3 cm)']),
                            buildDropdown('Episiotomi', controller.episiotomi,
                                ['Tidak dilakukan', 'Mediana', 'Mediolateral']),
                            buildDropdown(
                                'Robekan Perineum', controller.robekan, [
                              'Utuh dan derajat I',
                              'Derajat II',
                              'Derajat III-IV'
                            ]),
                          ]),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: controller.hitungRisiko,
                        icon: const Icon(Icons.analytics),
                        label: const Text('Hitung Risiko'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
