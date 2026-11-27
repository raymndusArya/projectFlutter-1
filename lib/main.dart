import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_flutter1/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Belajar Flutter Raymundus Arya',
      initialRoute: Routes.loginPageClone,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'SFUI'),
      getPages: Routes.myPages,
    );
  }
}
