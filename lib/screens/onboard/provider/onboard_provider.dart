import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardProvider extends ChangeNotifier {
  int currentpage = 0;
  final PageController controller = PageController();
  List<Map<String, dynamic>> pages = [
    {
      'icon': 'assets/images/onboard_pic1.png',
      'tittle': 'Manage your tasks',
      'subtittle':
          'You can easily manage all of your daily tasks in DoMe for free',
    },
    {
      'icon': 'assets/images/onboard_pic2.png',
      'tittle': 'Create daily routine',
      'subtittle':
          'In Uptodo  you can create your personalized routine to stay productive',
    },
    {
      'icon': 'assets/images/onboard_pic3.png',
      'tittle': 'Orgonaize your tasks',
      'subtittle':
          'You can organize your daily tasks by adding your tasks into separate categories',
    },
  ];

// now we have to check the status of our onboard screen 

 Future <void> saveonboard  ()async{

  final prefs=  await SharedPreferences.getInstance();
  await prefs.setBool('seen_onboard', true );

 }


  void nextPage() {
    if (currentpage == pages.length - 1) {
    } else {
      controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.bounceIn,
      );
    }
  }

  void backpage() {
    if (currentpage > 0) {
      controller.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.bounceInOut,
      );
    }
  }
}
