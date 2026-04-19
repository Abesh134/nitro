import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:module1/admin/home_admin.dart';
import 'package:module1/widget/support_widget.dart';

class AdminLogin extends StatefulWidget{
  const AdminLogin ({super.key});
  State<AdminLogin> createState() => _AdminLoginState();
}
class _AdminLoginState extends State<AdminLogin>{
  TextEditingController usernamecontroller= new TextEditingController();
  TextEditingController userpasswordcontroller= new TextEditingController();
  Widget build (BuildContext context)
  {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 100.0,left: 15.0, right: 20.0, bottom: 40.0),
          child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Image.asset("images/NITRO.png"),
                Center(
                  child: Text("Admin Panel", style:
                  AppWidget.semiboldTextFeildStyle(),),
                ),
                SizedBox(height: 20.0,),


                Text("Username", style:
                AppWidget.semiboldTextFeildStyle(),),
                SizedBox(height: 20.0,),
                Container(
                  padding: EdgeInsets.only(left: 20.0),
                  decoration: BoxDecoration(color: Color(0xFFF4F5F9),borderRadius: BorderRadius.circular(10)),
                  child: TextFormField(
                    controller: usernamecontroller,
                    decoration: InputDecoration(border: InputBorder.none, hintText: "Username"),
                  ),
                ),// Container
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

                    controller: userpasswordcontroller,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Password", // Changed hint text
                    ),
                  ), // TextField
                ), // Container

                SizedBox(height: 20.0),
                GestureDetector(
                  onTap: (){
                    LoginAdmin();
                  },
                  child: Center(
                    child: Container(
                      width: MediaQuery.of(context).size.width/2,
                      padding: EdgeInsets.all(18),
                      decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(30)),
                      child: Center(child: Text("LOGIN", style: TextStyle(color: Colors.white, fontSize:18.0, fontWeight: FontWeight.bold) ,)) ,
                    ),
                  ),
                ), // Container
                SizedBox(height: 20.0,),

              ],
            ),// Column children
          ), // Column
        ), // Container
      // SingleChildScrollView
    );// Scaffold
  }
  LoginAdmin(){
    FirebaseFirestore.instance.collection("Admin").get().then((snapshot){
      snapshot.docs.forEach((result){
        if(result.data()['username']!=usernamecontroller.text.trim()){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.purple,
              content: Center(child: Text("Your id is not correct!",style: TextStyle(fontSize: 20.0),))));
        }
        else if(result.data()['password']!=userpasswordcontroller.text.trim()){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.purple,
              content: Center(child: Text("Your password is not correct!",style: TextStyle(fontSize: 20.0),))));
        }
        else
          {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeAdmin()));
          }
      });
    });
}
}