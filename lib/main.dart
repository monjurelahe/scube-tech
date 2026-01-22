import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(const ScubeApp());
}

class ScubeApp extends StatelessWidget {
  const ScubeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SCUBE',
      initialRoute: AppRoutes.splash,
      getPages: AppPages.routes,
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}
