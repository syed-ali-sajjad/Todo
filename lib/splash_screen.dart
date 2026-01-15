

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/screens/onboard/onboard_screen.dart';
import 'package:todo_app/screens/startScreen/start_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    onboardstatus();

  }

  
    Future<void> onboardstatus() async {
      await Future.delayed(Duration(seconds: 2));
      final prefs = await SharedPreferences.getInstance();
      bool? seen = prefs.getBool('seen_onboard') ?? false;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => seen ? StartScreen() : OnboardScreen(),
        ),
      );
    }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [Center(child: Image.asset('assets/images/logo.png'))],
      ),
    );
  }
}
