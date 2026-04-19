import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:module1/pages/bottomnav.dart';
import 'package:module1/pages/home.dart';
import 'package:module1/pages/login.dart';
import 'package:module1/services/database.dart';
import 'package:module1/services/shared_pref.dart';
import 'package:module1/widget/support_widget.dart';
import 'package:random_string/random_string.dart';




class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}


class _SignUpState extends State<SignUp> {

  String? name, mail, password;
  TextEditingController nameController = new TextEditingController();
  TextEditingController mailController =  new TextEditingController();
  TextEditingController passwordController =  new TextEditingController();
  final _formkey = GlobalKey<FormState>();
  registration()async{
    if(password!=null && name !=null && mail!=null){
      try{
        UserCredential userCredential=await FirebaseAuth.instance.createUserWithEmailAndPassword(email: mail!, password: password!);
        
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.purple,
            content: Center(child: Text("REGISTERED SUCCESSFULLY",style: TextStyle(fontSize: 20.0),))));
        String Id= randomAlphaNumeric(10);
        await SharedPreferenceHelper().saveUserEmail(mailController.text);
        await SharedPreferenceHelper().saveUserId(Id);
        await SharedPreferenceHelper().saveUserName(nameController.text);
        await SharedPreferenceHelper().saveUserImage("abesh.jpg");



        Map<String, dynamic>userInfoMap={
          "Name":nameController.text,
          "Email":mailController.text,
          "Id":Id,
          "Image": "abesh.jpg",
        };
        await DatabaseMethods().addUserDetails(userInfoMap, Id);
        Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomNav()));
      } on FirebaseException catch(e){
        if(e.code=='weak-password'){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.purple,
              content: Text("Password provided is too Weak",style: TextStyle(fontSize: 20.0),)));
        }
        else if(e.code=='email-already-in-use'){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.purple,
              content: Text("Account already Exist!",style: TextStyle(fontSize: 20.0),)));
        }
      }
    }
  }




  @override
  Widget build(BuildContext context) {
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
    child: Text("Sign Up", style:
    AppWidget.semiboldTextFeildStyle(),),
    ),
    SizedBox(height: 20.0,),
    Text("Please enter the details below to\n                      continue.", style:
    AppWidget.LightTextFeildStyle(),
    ),
    SizedBox(height: 40.0,),
    Text("Name", style:
    AppWidget.semiboldTextFeildStyle(),),
    SizedBox(height: 20.0,),
    Container(
    padding: EdgeInsets.only(left: 20.0),
    decoration: BoxDecoration(color: Color(0xFFF4F5F9),borderRadius: BorderRadius.circular(10)),
    child: TextFormField(
      validator: (value){
        if(value==null || value.isEmpty){
          return'Please Enter your name';
        }

          return null;

      },

     controller: nameController ,
    decoration: InputDecoration(border: InputBorder.none, hintText: "Name"),
    ),
    ),// Container
              SizedBox(height: 10.0),
              Text(
                "Email",
                style: AppWidget.semiboldTextFeildStyle(),
              ), // Text
              SizedBox(height: 10.0),
              Container(
                padding: EdgeInsets.only(left: 20.0),
                decoration: BoxDecoration(
                  color: Color(0xFFF4F5F9),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: TextFormField(
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return'Please Enter your Email ID';
                    }

                    return null;

                  },

                  controller: mailController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Email", // Added hintText
                  ),
                ), // TextField
              ), // Container
              SizedBox(height: 10.0),
              Text(
                "Password",
                style: AppWidget.semiboldTextFeildStyle(),
              ), // Text
              SizedBox(height: 10.0),
              Container(
                padding: EdgeInsets.only(left: 20.0),
                decoration: BoxDecoration(
                  color: Color(0xFFF4F5F9),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: TextFormField(
                  obscureText: true,
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return'Please Enter your Password';
                    }

                    return null;

                  },
                  controller: passwordController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Password", // Changed hint text
                  ),
                ), // TextField
              ), // Container

              SizedBox(height: 20.0),
              GestureDetector(
                onTap: (){
                  if(_formkey.currentState!.validate()){
                    setState(() {
                      name= nameController.text;
                      mail= mailController.text;
                      password=passwordController.text;
                    });
                  }
                  registration();
                },
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width/2,
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(30)),
                    child: Center(child: Text("SIGN UP", style: TextStyle(color: Colors.white, fontSize:18.0, fontWeight: FontWeight.bold) ,)) ,
                  ),
                ),
              ), // Container
              SizedBox(height: 20.0,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?", style:AppWidget.LightTextFeildStyle() ,),
                  GestureDetector(
                      onTap: ()
                      {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                      },
                      child: Text("Sign In", style:  TextStyle(color: Colors.purple,fontSize: 16.0, fontWeight: FontWeight.w500),)),
                ],
              ),
            ],
            ),// Column children
          ), // Column
        ), // Container
      ), // SingleChildScrollView
    );// Scaffold
  }
}