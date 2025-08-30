

import 'package:billa_app_task1/presentation_layer/screens/home_screen.dart';
import 'package:flutter/material.dart';

import 'constant/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Billa App",
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeScreen,
      routes: {AppRoutes.homeScreen: (ctx) => HomeScreen()},
    );
  }
}
