import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_app/src/pages/main_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: MainPage());
  }
}
