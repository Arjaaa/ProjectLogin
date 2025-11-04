import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_api_controller.dart';

class LoginApiPage extends StatelessWidget {
  LoginApiPage({super.key});

  // ✅ Pastikan controller selalu tersedia (pakai putIfAbsent agar tidak crash)
  final LoginApiController controller =
      Get.put(LoginApiController(), permanent: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Login API + Google"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 🔹 Input email
                _buildTextField(
                  hint: "Masukkan email",
                  controller: controller.emailController,
                ),
                const SizedBox(height: 20),

                // 🔹 Input password
                _buildTextField(
                  hint: "Masukkan password",
                  controller: controller.passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 30),

                // 🔹 Tombol aksi
                Obx(() {
                  if (controller.isLoading.value) {
                    return const CircularProgressIndicator();
                  } else {
                    return Column(
                      children: [
                        // Tombol Login API
                        ElevatedButton(
                          onPressed: controller.loginApi,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Login API",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Tombol Login Google
                        ElevatedButton.icon(
                          icon: Image.asset(
                            'assets/img/google.png',
                            height: 24,
                            width: 24,
                          ),
                          label: const Text(
                            "Login dengan Google",
                            style: TextStyle(fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            side: const BorderSide(color: Colors.grey),
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: controller.loginWithGoogle,
                        ),
                      ],
                    );
                  }
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Widget pembangun textfield
  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 12,
        ),
      ),
    );
  }
}
