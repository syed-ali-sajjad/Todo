import 'package:flutter/material.dart';
import 'package:todo_app/bottombar/bottombar_screen.dart';
import 'package:todo_app/const/color.dart';
import 'package:todo_app/screens/loginScreen/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  TextEditingController namecontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  TextEditingController confirmpasswordcontroller=TextEditingController();
  // now we have to make a error string
   String? nameerror;
   String? passworderror;
   String? confirmpassworderror;

// now we have to make a function 
void checkfield(){

  setState(() {
    nameerror=namecontroller.text.trim().isEmpty
    ? "please enter your Name"
    : null;

    passworderror=passwordcontroller.text.trim().isEmpty
    ? "Please enter a Strong Passowrd"
    : null;

    confirmpassworderror=confirmpasswordcontroller.text.trim().isEmpty
    ? "Please Retype your Password"
    : null;

    if(
      nameerror==null&&
      passworderror==null&&
      confirmpassworderror==null
    )
    {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: 
        Text("Registered Succesfully")
        )
      );
      {

        
          Navigator.push(context, MaterialPageRoute(builder: (_)=>BottombarScreen()));
      }
    }

  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.black,
resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (_)=>LoginScreen()));
        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 15),

              Text(
                "Register Here",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 27,
                ),
              ),

              SizedBox(height: 30),

              TextField(
                style: TextStyle(
                  color: Colors.white
                ),
                controller: namecontroller,
                decoration: InputDecoration(
                  errorText: nameerror,
                  labelText: "Username",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: "Enter Your Username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 27),
              TextField(
                style: TextStyle(
                  color: Colors.white
                ),
                controller: passwordcontroller,
                decoration: InputDecoration(
                  errorText: passworderror,
                  labelText: "Password",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: "Enter Your password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
   SizedBox(height: 27),
              TextField(
                style: TextStyle(
                  color: Colors.white
                ),
                controller: confirmpasswordcontroller,
                decoration: InputDecoration(
                  errorText: confirmpassworderror,
                  labelText: "Confirm Password",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: "Confirm Your Password Again",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 50),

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
                    "Register",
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
                    "Already have an account !",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Login",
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