import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:module1/pages/bottomnav.dart';
import 'package:module1/pages/home.dart';
import 'package:module1/pages/signup.dart';
import 'package:module1/widget/support_widget.dart';

class Login extends StatefulWidget{
  const Login ({super.key});
  State<Login> createState() => _LoginState();
}
class _LoginState extends State<Login>{
  String mail="", password="";
  TextEditingController mailController =  new TextEditingController();
  TextEditingController passwordController =  new TextEditingController();
  final _formkey = GlobalKey<FormState>();

  userLogin() async{
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: mail, password: password);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.purple,
          content: Center(child: Text("Welcome to Nitro Cart",style: TextStyle(fontSize: 20.0),))));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomNav()));

    }on FirebaseAuthException catch(e){
      if(e.code=='user-not-found'){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.purple,
            content: Text(
              "No User Found for this Email",
              style: TextStyle(fontSize: 20.0),)));
      }
      else if(e.code=='wrong-password')
        {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.purple,
              content: Text(
                "Wrong Password provided ",
                style: TextStyle(fontSize: 20.0),)));
        }
    }
  }



  Widget build (BuildContext context)
  {
    return Scaffold(

      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 100.0,left: 15.0, right: 20.0, bottom: 40.0),
          child: Form(
            key: _formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Image.asset("images/NITRO.png"),
                Center(
                  child: Text("Sign In", style:
                  AppWidget.semiboldTextFeildStyle()),
                ),

                SizedBox(height: 20.0,),
                Text("Please enter the details below to\n                      continue.", style:
                AppWidget.semiboldTextFeildStyle()),



                SizedBox(height: 40.0,),
                Text("Email", style:
                AppWidget.semiboldTextFeildStyle()),
                SizedBox(height: 20.0,),

                Container(
                  padding: EdgeInsets.only(left: 20.0),
                  decoration: BoxDecoration(color: Color(0xFFF4F5F9),borderRadius: BorderRadius.circular(10)),
                  child: TextFormField(
                    validator: (value){
                      if(value==null || value.isEmpty){
                        return'Please Enter your Email ID';
                      }

                      return null;

                    },
                    controller: mailController,

                    //remove a line in textfeild
                    decoration: InputDecoration(border: InputBorder.none, hintText: "Email"),
                    //for hints text  here i used padding
                  ),
                ),

                SizedBox(height: 20.0,),
                Text("Password", style:
                AppWidget.semiboldTextFeildStyle()),
                SizedBox(height: 20.0,),
                Container(
                  padding: EdgeInsets.only(left: 20.0),
                  decoration: BoxDecoration(color: Color(0xFFF4F5F9),borderRadius: BorderRadius.circular(10)),
                  child: TextFormField(
                    validator: (value){
                      if(value==null || value.isEmpty){
                        return'Please Enter your password';
                      }

                      return null;

                    },
                    controller: passwordController,
                    decoration: InputDecoration(border: InputBorder.none, hintText: "Password"),
                    //here also padding is use
                  ),
                ),
                SizedBox(height: 20.0,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Forgot Password?", style:  TextStyle(color: Colors.purple,fontSize: 16.0, fontWeight: FontWeight.w500),),
                  ],
                ),
                SizedBox(height:10.0 ,),

                GestureDetector(
                  onTap: (){
                    if(_formkey.currentState!.validate()){
                      setState(() {
                        mail=mailController.text;
                        password=passwordController.text;
                      });
                    }
                    userLogin();
                  },
                  child: Center(
                    //for create a login button ,i need Container
                    child: Container(
                      width: MediaQuery.of(context).size.width/2,
                      padding: EdgeInsets.all(18),
                      decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(30)),
                      child: Center(child: Text("LOGIN", style: TextStyle(color: Colors.white, fontSize:18.0, fontWeight: FontWeight.bold) ,)) ,
                    ),
                  ),
                ),
                SizedBox(height: 20.0,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?", style:AppWidget.LightTextFeildStyle(),),
                    //for going signup page in one tap
                    GestureDetector(
                        onTap: ()
                        {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUp()));
                        },
                        child: Text("Sign Up", style:  TextStyle(color: Colors.purple,fontSize: 16.0, fontWeight: FontWeight.w500),)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}