import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../routes/routes.dart';
import 'login_api_controller.dart';

class ProfileController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// 🔹 Fungsi logout lengkap
  Future<void> logout() async {
    try {
      // 🔸 1. Logout dari Google dan Firebase
      await _googleSignIn.signOut();
      await _auth.signOut();

      // 🔸 2. Hapus semua data di SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // 🔸 3. Bersihkan field login kalau controller aktif
      if (Get.isRegistered<LoginApiController>()) {
        final loginController = Get.find<LoginApiController>();
        loginController.emailController.clear();
        loginController.passwordController.clear();
      }

      // 🔸 4. Pindah ke halaman splashscreen
      Get.offAllNamed(AppRoutes.splashscreen);

      // 🔸 5. Snackbar sukses
      Get.snackbar(
        "Logout Berhasil",
        "Kamu telah keluar dari akun.",
        snackPosition: SnackPosition.TOP,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal logout: $e",
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}
