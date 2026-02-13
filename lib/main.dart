import 'package:database_integration/registration.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Database Integration',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(titleLarge: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500)),
        appBarTheme: AppBarTheme(elevation: 0, scrolledUnderElevation: 0, centerTitle: true, backgroundColor: Colors.black, foregroundColor: Colors.white),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: RegistrationPage(),
    );
  }
}
