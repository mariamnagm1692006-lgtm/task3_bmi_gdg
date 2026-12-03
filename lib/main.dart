import 'package:flutter/material.dart';
import 'package:task3_bmi_gdg/screens/home_screen.dart';
import 'package:task3_bmi_gdg/screens/result_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
