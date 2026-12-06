import 'package:flutter/material.dart';
import 'package:flutter_beginner_01/screen/ScreenHome.dart';
import 'package:flutter_beginner_01/screen/chart_screen.dart';

class logInScreen extends StatelessWidget {
   logInScreen({super.key});

  // final usernameController =TextEditingController();
  // final passController =TextEditingController();
   final TextEditingController usernameController = TextEditingController(text: "root");
   final TextEditingController passController = TextEditingController(text: "root");
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color(0xff0F5070),

      body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(22.0),
              child: Column(
                      children: [
                        Align(alignment: Alignment.topLeft,
                          child: Text("Welcome",style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                              color: Color(0xff4187A6)))
                        ),
                        Align(alignment: Alignment.topLeft,
                          child: Text("To my Perfume House",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15,color: Color(0xff4187A6)))
                        ),
                        Align(alignment: Alignment.topLeft,
                          child: Text("Will make your day",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15,color: Color(0xff4187A6)))
                        ),


                        Image.network("https://img.pikbest.com/png-images/20240909/sophisticated-luxury-perfume-logo-gold-letter-m-on-white_10823724.png!sw800",width: 250,),
                        Text("Perfume House",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Color(0xffF5BE2C))),SizedBox(height: 20),
                        SizedBox(height: 10),
                        SizedBox(height: 10,),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xff4187A6),
                            borderRadius: BorderRadius.circular(8)
                          ),
                          child: TextField(
                            cursorColor: Colors.white,
                            style: TextStyle(color: Colors.white),
                            controller: usernameController,
                            decoration: InputDecoration(
                              hintText: "Enter Username",
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.person,color:Color(0xff0F5070)),
                            ),
                          ),
                        ),SizedBox(height: 10),
                        Container(
                            decoration: BoxDecoration(
                            color: Color(0xff4187A6),
                            borderRadius: BorderRadius.circular(8)
                            ),
                            child: TextField(
                              cursorColor: Colors.white,
                              style: TextStyle(color: Colors.white),
                              controller: passController,
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: "Enter Password",
                                border: InputBorder.none,
                                prefixIcon: Icon(Icons.lock,color:Color(0xff0F5070) ),
                              ),
                            ),
                        ),SizedBox(height: 10,),

                        Container(
                          height: 40,width: 200,
                          decoration: BoxDecoration(
                          color: Color(0xff112636),
                          borderRadius: BorderRadius.circular(8),
                        ),
                          child: ElevatedButton(style:
                            ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                                  elevation: 0,),

                              onPressed: (){
                            final username =usernameController.text;
                            final pass= passController.text;
                            print("username : ${username} | password ${pass} ");

                            if(username == "root" && pass == "root"){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                            }
                            else{
                              showBasicSnackBar(context);

                            };
                          }, child: Text('Login',style: TextStyle(color: Colors.white),)),
                        ),SizedBox(height: 5,),
                        Row(mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have account?",style: TextStyle(color: Colors.white),),
                            TextButton(onPressed: (){}, child: Text("Sign up",style: TextStyle(color: Colors.amber),))
                          ],
                        ),
                      ],
                    ),
            ),
          )),
    );
  }
}

void showBasicSnackBar(BuildContext context){
  const snackBar = SnackBar(
      content: Text("Login Failed"),);
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

