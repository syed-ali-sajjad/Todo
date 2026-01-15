import 'package:flutter/material.dart';
import 'package:todo_app/bottombar/bottombar_screen.dart';
import 'package:todo_app/const/color.dart';
import 'package:todo_app/screens/registerScreen/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController passwordcontroller =TextEditingController();
  

  String? nameerror;
  String? passworderror;
  
  // now we have to make a function to controll it .

  void checkfield (){

    setState(() {
      nameerror= namecontroller.text.trim().isEmpty
      ? "Please enter your Name"
      : null;

      passworderror =passwordcontroller.text.trim().isEmpty
      ? "please enter a String Password"
      : null;

     
    });
    if(
      nameerror==null&&
      passworderror==null)
      
      {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registerd Sucsesfully"))
        );
        {

          Navigator.push(context, MaterialPageRoute(builder: (_)=>BottombarScreen()));
        }
      }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_)=>RegisterScreen()));
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),

              Text(
                "Login Here",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 27,
                ),
              ),

              SizedBox(height: 53),

              TextField(
             controller: namecontroller,
                decoration: InputDecoration(
                  errorText: nameerror,
                  fillColor: Colors.white,
                  labelText: "Username",labelStyle: TextStyle(
                    color: Colors.white
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: "Enter Your Username",hintStyle: TextStyle(
                    color: Colors.white
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 42),

              TextField(
                controller: passwordcontroller,
                style: TextStyle(
                  color: Colors.white
                ),
                
                decoration: InputDecoration(
                  errorText: passworderror,
                  labelText: "Password",labelStyle: TextStyle(
                    color: Colors.white
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: "Enter Your Password",hintStyle: TextStyle(
                    color: Colors.white
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 70),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.appColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {

checkfield();


                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 23,
                      color: Colors.white
                    ),
                  ),
                ),
              ),

              SizedBox(height: 29),

              Text(
                "───────── or ──────────",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),

              SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.g_mobiledata, size: 44,color: AppColors.appColor,),
                label: Text("Sign In with Google",style: TextStyle(color: Colors.white),),
              ),

              SizedBox(height: 22),

              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.apple, color: Colors.white,size: 40,),
                label: Text("Sign In with Apple",style: TextStyle(color: Colors.white),),
              ),

              SizedBox(height: 55),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegisterScreen()),
                      );
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
