import 'package:flutter/material.dart';
import 'package:todo_app/calenderScreen/calender_screen.dart';
import 'package:todo_app/const/color.dart';
import 'package:todo_app/foucsScreen/focus_screen.dart';
import 'package:todo_app/homeScreen/home_screen.dart';
import 'package:todo_app/profileScreren/profile_screen.dart';

class BottombarScreen extends StatefulWidget {
  const BottombarScreen({super.key});

  @override
  State<BottombarScreen> createState() => _BottombarScreenState();
}

class _BottombarScreenState extends State<BottombarScreen> {
int selectedindex=0;

  final List<Widget> pages=[   /// this is a list of our screens which will be conected in bottom bar 
HomeScreen(),
CalenderScreen(),
FocusScreen(),
ProfileScreen(),

];
  // now we have to make a logic (func)
  void _onTap (int index){
    setState(() {
      selectedindex=index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 floatingActionButton: FloatingActionButton(
    onPressed: () {
 
    },
    backgroundColor: AppColors.appColor,
    //mini: true,
      shape: const CircleBorder(),
    child: Icon(Icons.add,size: 30,),
  ),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,


      body:IndexedStack(
        index: selectedindex,
        children: pages,
          
        
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindex,
        type: BottomNavigationBarType.fixed,
        onTap: _onTap,
        backgroundColor: const Color.fromARGB(137, 50, 48, 48),
        selectedItemColor:Colors.green,
        unselectedItemColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Index"),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month),label: "Calender"),
        //IconButton(onPressed: (){}, icon: Icon(Icons.add)); 


        BottomNavigationBarItem(icon: Icon(Icons.center_focus_strong),label: "Focus"),
        BottomNavigationBarItem(icon: Icon(Icons.person_3_outlined),label: "Profile")
      
        ]
      ),
    );
  }
}