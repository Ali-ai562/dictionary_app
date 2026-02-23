import 'package:dictionary_app/controllers/api_controller.dart';
import 'package:dictionary_app/views/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import 'controllers/theme_controller.dart';

void main() {
  Get.put(ThemeController());
  Get.put(ApiController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCtrl = Get.find<ThemeController>();
    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        builder: EasyLoading.init(),
        title: 'Dictionary App',
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: themeCtrl.isLight.value ? ThemeMode.light : ThemeMode.dark,
        home: const HomePage(),
      );
    });
  }
}
