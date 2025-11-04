import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:latihan2/pages/profile_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../pages/login_api_page.dart';
import '../network/client_network.dart';

class LoginApiController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  var user = Rx<User?>(null);
  var isLoading = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _loadExistingUser();
  }

  /// ✅ Hanya cek apakah user sudah login di Firebase (tanpa navigasi ulang)
  Future<void> _loadExistingUser() async {
    final currentUser = _auth.currentUser;
    if (currentUser != null) {
      user.value = currentUser;
    }
  }

  /// 🔹 Login manual via API
  Future<void> loginApi() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Semua field harus diisi");
      return;
    }

    try {
      isLoading.value = true;
      final response = await ClientNetwork.login(email, password);
      isLoading.value = false;

      if (response['success'] == true || response['status'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('username', email);
        Get.offAll(() => ProfilePage());
      } else {
        Get.snackbar("Error", response['message'] ?? 'Login gagal');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    }
  }

  /// 🔹 Login dengan Google
  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        isLoading.value = false;
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('username', googleUser.displayName ?? 'User');
      Get.offAll(() => ProfilePage());
    } catch (e) {
      Get.snackbar("Error", "Login Google gagal: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// 🔹 Logout
  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    clearFields();
    Get.offAll(() => LoginApiPage());
  }

  /// 🔹 Bersihkan input
  void clearFields() {
    emailController.clear();
    passwordController.clear();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
