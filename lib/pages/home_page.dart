import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan2/controllers/home_controller.dart';
import 'package:latihan2/controllers/contact_controller.dart';
import 'package:latihan2/pages/calculator_page.dart';
import 'package:latihan2/pages/contact_page.dart';
import 'package:latihan2/pages/profile_page.dart';
import 'package:latihan2/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi controller yang dibutuhkan
    final HomeController controller = Get.put(HomeController());
    final ContactController contactController = Get.put(ContactController());

    final pages = [CalculatorPage(), ContactPage(), ProfilePage()];
    final titles = ["Calculator Page", "Contact Page", "Profile Page"];

    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(
            titles[controller.selectedIndex.value],
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                accountName: Text(
                  "Arza Armandhito",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                accountEmail: Text("dhitoarza@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("lib/assets/img/profl.png"),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text("Calculator"),
                onTap: () {
                  controller.changePage(0);
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.contacts),
                title: const Text("Contact"),
                onTap: () {
                  controller.changePage(1);
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Profile"),
                onTap: () {
                  controller.changePage(2);
                  Get.back();
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.clear();
                  Get.offAllNamed(AppRoutes.loginapi);
                },
              ),
            ],
          ),
        ),
        body: pages[controller.selectedIndex.value],
      ),
    );
  }
}
