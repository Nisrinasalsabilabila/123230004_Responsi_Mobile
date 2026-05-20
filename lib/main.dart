import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'controllers/auth_controller.dart';
import 'controllers/favorite_controller.dart';
import 'views/login_view.dart';
import 'views/main_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(
    'cartBox',
  ); 

  final AuthController authController = Get.put(
    AuthController(),
    permanent: true,
  );
  Get.put(
    FavoriteController(),
    permanent: true,
  ); // Solusi FIX dependency error layar merah

  runApp(
    Obx(() {
      String initialRoute = authController.isLoggedIn.value
          ? '/main'
          : '/login';

      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Keripikroll App',
        initialRoute: initialRoute,
        getPages: [
          GetPage(name: '/login', page: () => LoginView()),
          GetPage(name: '/main', page: () => MainView()),
        ],
      );
    }),
  );
}
