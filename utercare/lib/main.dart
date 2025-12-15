import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:utercare/app/modules/history/controllers/history_controller.dart';
import 'app/routes/app_pages.dart';
import 'app/data/services/storage_service.dart';
import 'app/data/services/api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize storage service for local data persistence
  final storageService = await StorageService().init();
  Get.put(storageService);

  // Register ApiService and other controllers
  Get.put<ApiService>(ApiService());
  Get.put(HistoryController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "UTERCARE",
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
    );
  }
}
