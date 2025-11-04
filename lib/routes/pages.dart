import 'package:get/get.dart';
import 'package:latihan2/bindings/calculator_binding.dart';
import 'package:latihan2/bindings/contact_binding.dart';
import 'package:latihan2/bindings/home_binding.dart';
import 'package:latihan2/bindings/login_api_binding.dart';
import 'package:latihan2/bindings/premiere_binding.dart';
import 'package:latihan2/bindings/profile_binding.dart';
import 'package:latihan2/bindings/splashscreen_binding.dart';
import 'package:latihan2/pages/calculator_page.dart';
import 'package:latihan2/pages/contact_page.dart';
import 'package:latihan2/pages/home_page.dart';
import 'package:latihan2/pages/login_api_page.dart';
import 'package:latihan2/pages/premier_table.dart';
import 'package:latihan2/pages/profile_page.dart';
import 'package:latihan2/pages/splashscreen_page.dart';
import 'routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.loginapi,
      page: () => LoginApiPage(),
      binding: LoginApiBinding(),
    ),
    GetPage(
      name: AppRoutes.splashscreen,
      page: () => SplashscreenPage(),
      binding: SplashscreenBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfilePage(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.calculator,
      page: () => CalculatorPage(),
      binding: CalculatorBinding(),
    ),
    GetPage(
      name: AppRoutes.contact,
      page: () => ContactPage(),
      binding: ContactBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.premiertable,
      page: () => PremierTablePage(),
      binding: PremiereBinding(),
    ),
  ];
}
