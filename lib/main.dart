import 'package:flutter/material.dart';
import 'package:french_gallery/pages/home_page.dart';
import 'package:get/route_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(fontFamily: "Optima"),
      home: HomePage(),
    );
  }
}
