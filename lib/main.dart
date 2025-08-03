import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:footware_client/controller/home_controller.dart';
import 'package:footware_client/controller/login_controller.dart';
import 'package:footware_client/pages/login_page.dart';
import 'package:footware_client/pages/register_page.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Firebase initialize আগে একবারই করো
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyD3w4IZJ_gBLi1J13e8YukogYXoJAxmGgo',
        appId: '1:1086600728826:android:12f800b467be813f77f943',
        messagingSenderId: '1086600728826',
        projectId: 'rapid-project-6c6a3',
      ),
    );
  }

  // ✅ Controller Inject (one time)
  Get.put(LoginController());
  Get.put(HomeController());

  // ✅ App Run
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false, // ✅ optional clean look
      title: 'Footware Client',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LoginPage(), // ✅ Start with Register Page
    );
  }
}
