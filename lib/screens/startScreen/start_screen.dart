import 'package:flutter/material.dart';
import 'package:todo_app/const/color.dart';
import 'package:todo_app/screens/loginScreen/login_screen.dart';
import 'package:todo_app/screens/registerScreen/register_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Padding(
          padding: const EdgeInsets.only(top: 55, left: 22, right: 22),
          child: Column(
            children: [
              Text(
                "Welcome to UpTodo",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontSize: 32,
                ),
              ),
              SizedBox(height: 35),
              Text(
                "Please login to your account or create new account to continue",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 377),
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
                        backgroundColor: const Color.fromRGBO(136, 117, 255, 1),
                      ),
                    
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
                        side: BorderSide(
                          color: AppColors.appColor
                        ),
                        backgroundColor: Colors.black
                      ),
                    
                      onPressed: () {

                         Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegisterScreen()),
                      );
                      },
                      child: Text(
                        "Create New Account",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
