import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:latihan2/bindings/login_api_binding.dart';
import 'package:latihan2/controllers/notification_controller.dart';
import 'package:latihan2/routes/pages.dart';
import 'package:latihan2/routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Inisialisasi controller notifikasi
  Get.put(NotificationController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter FCM Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      // 🔹 Rute awal
      initialRoute: AppRoutes.splashscreen,

      // 🔹 Daftar halaman GetX
      getPages: AppPages.pages,

      // ✅ Tambahkan ini supaya LoginApiController langsung aktif
      initialBinding: LoginApiBinding(),
    );
  }
}
