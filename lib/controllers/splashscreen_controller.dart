import 'package:get/get.dart';
import 'package:latihan2/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    // ⏳ Tampilkan splash 2-3 detik
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    final username = prefs.getString("username");

    print("🟢 Splash → isLoggedIn: $isLoggedIn, username: $username");

    if (isLoggedIn && username != null && username.isNotEmpty) {
      Get.offAllNamed(AppRoutes.profile);
    } else {
      Get.offAllNamed(AppRoutes.loginapi);
    }
  }
}
