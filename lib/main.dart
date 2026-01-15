import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/screens/onboard/provider/onboard_provider.dart';
import 'package:todo_app/splash_screen.dart';
///import 'package:todo_app/onboard_provider.dart'; // adjust path if needed

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OnboardProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TODO App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}
