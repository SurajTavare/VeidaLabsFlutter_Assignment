import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiji_app/screens/jiji_home.dart';

void main() {
  runApp(const JijiApp());
}

class JijiApp extends StatelessWidget {
  const JijiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Jiji",
      home: const JijiHome(),
    );
  }
}
