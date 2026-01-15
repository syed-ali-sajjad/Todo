import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:todo_app/screens/onboard/provider/onboard_provider.dart';
import 'package:todo_app/screens/startScreen/start_screen.dart';



class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  @override
  Widget build(BuildContext context) {

    final provider =Provider.of <OnboardProvider>(context);
    return Scaffold(
  

//   int currentpage = 0;
//   late PageController _controller;
  
//   @override
//   void initState() {
//     super.initState();
//     _controller = PageController();
//   checkonboardstatus();
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     _controller.dispose();
//   }

//   void nextpage() async {
//     if (currentpage == pages.length - 1) {
//       SharedPreferences pref=  await SharedPreferences.getInstance();
//       pref.setBool('onboardingstatus', true);
//       Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StartScreen()));
//     } else {
//       _controller.nextPage(
//         duration: Duration(milliseconds: 300),
//         curve: Curves.bounceInOut,
//       );
//     }
//   }

//   void previouspage() {
//     if (currentpage > 0) {
//       _controller.previousPage(
//         duration: Duration(milliseconds: 300),
//         curve: Curves.bounceInOut,
//       );
//     }
//   }
//  Future <void> checkonboardstatus () async{
//   SharedPreferences pref= await SharedPreferences.getInstance()  ;
//   bool? seen = pref.getBool('onboardingstatus')  ;/// this seen is a bool var which stores the value of status i.e true or false 
//   if(seen!= null){
// Navigate();
//   }
//   }
//   void Navigate(){
//     Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>StartScreen()));
//   }

 
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton(
              onPressed: () {},
              child: Text("Skip", style: TextStyle(color: Colors.white)),
            ),
            Expanded(
              child: PageView.builder(
                
                itemCount: provider.pages.length,
                controller: provider.controller,
                onPageChanged: (index) {
                  setState(() {
                    provider.currentpage = index;
                  });
                },

                itemBuilder: (context, index) {
                  final listpages =     provider.pages[index];
                  return Column(
                    children: [
                      Image.asset(listpages['icon']),
                      SizedBox(height: 66),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: List.generate(
                          provider.pages.length,
                          (index) => AnimatedContainer(
                            duration: Duration(microseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            height: 7,
                            width: provider.currentpage == index ? 60 : 40,
                            decoration: BoxDecoration(
                              color: provider.currentpage == index
                                  ? Colors.lightGreenAccent
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 33),
                      Text(
                        listpages['tittle'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 17),
                      Text(
                        listpages['subtittle'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(onPressed: provider.backpage, child: Text('Back')),

                  ElevatedButton(onPressed: ()async{
                    if(provider.currentpage==provider.pages.length-1){
                     await provider.saveonboard();
                     Navigator.push(context, MaterialPageRoute(builder: (_)=>StartScreen()));
                    }  
                    else{
provider.nextPage();

                    }                      
                  },
                  
                  
                  child:
                   Text(provider.currentpage==provider.pages.length-1
                   
                   ?
                   'Get Strated' : 'Next'
                   ),
                   ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
