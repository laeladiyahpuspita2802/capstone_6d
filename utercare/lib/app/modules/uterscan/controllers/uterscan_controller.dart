import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/data/services/api_service.dart';
import 'package:utercare/app/data/services/storage_service.dart';
import 'package:utercare/app/modules/history/controllers/history_controller.dart';
import 'package:utercare/app/routes/app_pages.dart';

class UterscanController extends GetxController {
  var paritas = ''.obs;
  var usiaIbu = ''.obs;
  var imt = ''.obs;
  var kenaikanBB = ''.obs;
  var genitalHiatus = ''.obs;
  var perinealBody = ''.obs;
  var jenisPersalinan = ''.obs;
  var kalaI = ''.obs;
  var kalaII = ''.obs;
  var beratBayi = ''.obs;
  var episiotomi = ''.obs;
  var robekan = ''.obs;

  var skor = 0.obs;
  var tingkatKeparahan = ''.obs;

  final HistoryController _historyController = Get.find<HistoryController>();
  final StorageService _storageService = Get.find<StorageService>();
  final ApiService _apiService = Get.find<ApiService>();

  void hitungRisiko() async {
    skor.value = 0;

    if (paritas.value == 'Multipara') skor += 2;
    else if (paritas.value == 'Primipara') skor += 1;

    if (usiaIbu.value == '>35 tahun') skor += 2;
    else if (usiaIbu.value == '<20 tahun') skor += 1;

    if (imt.value == 'Overweight' || imt.value == 'Obese') skor += 2;
    if (kenaikanBB.value == 'Kurang (<8 kg)' || kenaikanBB.value == 'Lebih') skor += 1;
    if (genitalHiatus.value == 'Lebar (>3,75 cm)') skor += 2;
    if (perinealBody.value == 'Pendek (<3 cm)') skor += 2;
    if (jenisPersalinan.value == 'Vakum') skor += 2;
    if (kalaI.value == '8-18 jam') skor += 1;
    if (kalaII.value == '>30 menit') skor += 1;
    if (beratBayi.value == 'Lebih' || beratBayi.value == 'Kurang') skor += 1;
    if (episiotomi.value == 'Mediolateral' || episiotomi.value == 'Mediana') skor += 1;
    if (robekan.value == 'Derajat II' || robekan.value == 'Derajat III-IV') skor += 2;

    if (skor.value <= 4) tingkatKeparahan.value = 'aman';
    else if (skor.value <= 12) tingkatKeparahan.value = 'sedang';
    else tingkatKeparahan.value = 'berat';

    await kirimDataKeBackend();

    Get.dialog(
      AlertDialog(
        title: const Text('Hasil Analisis'),
        content: Text('Skor Risiko: ${skor.value}\nTingkat Keparahan: ${tingkatKeparahan.value}'),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              if (tingkatKeparahan.value != 'berat') {
                Get.toNamed(Routes.LATIHANREKOMENDASI, arguments: tingkatKeparahan.value);
              } else {
                Get.offAllNamed(Routes.HOME);
              }
            },
            child: const Text('Lihat Rekomendasi'),
          ),
        ],
      ),
    );
  }

  Future<void> kirimDataKeBackend() async {
    try {
      final token = _storageService.getToken();
      if (token == null) throw Exception('Token tidak ditemukan');

      final data = {
        'paritas': paritas.value,
        'usia_ibu': usiaIbu.value,
        'imt': imt.value,
        'kenaikan_bb': kenaikanBB.value,
        'genital_hiatus': genitalHiatus.value,
        'perineal_body': perinealBody.value,
        'jenis_persalinan': jenisPersalinan.value,
        'kala_i': kalaI.value,
        'kala_ii': kalaII.value,
        'berat_bayi': beratBayi.value,
        'episiotomi': episiotomi.value,
        'robekan': robekan.value,
        'skor': skor.value,
        'tingkat_keparahan': tingkatKeparahan.value,
      };

      print('Data dikirim: $data');

      // Tambahkan ke riwayat
      await _historyController.addHistory('Assesmen risiko: ${tingkatKeparahan.value}');


      await _apiService.submitAssesment(token, data);
    } catch (e) {
      print('Error kirim asesmen: $e');
      Get.snackbar('Error', 'Gagal mengirim data asesmen: $e');
    }
  }
}
