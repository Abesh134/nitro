import 'package:flutter/material.dart';
import 'package:module1/admin/admin_login.dart';
import 'package:module1/pages/login.dart';
import 'package:module1/pages/signup.dart';

import '../widget/support_widget.dart';

class Choose extends StatefulWidget{
  const Choose ({super.key});
  State<Choose> createState() => _ChooseState();
}
class _ChooseState extends State<Choose>{
  Widget build (BuildContext context)
  {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F1),
      body: Container(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(

                margin: EdgeInsets.only(left: 20.0,right: 20),
                padding: EdgeInsets.only(top: 20.0,left: 20.0,right: 20.0),

                child : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 100,),

                  Image.asset("images/NITRO.png"),

                  SizedBox(height: 20,),
                  Center(
                    child: Text("Nitro Cart", style: TextStyle(color: Colors.purple, fontSize:50.0, fontWeight: FontWeight.bold) ,
                    ),
                  ),
                  SizedBox(height: 15.0,),
                  Center(
                    child: Text( "-Your Ultimate shopping \n            destination!", style:
                    AppWidget.LightTextFeildStyle(),
                    ),
                  ),
                  SizedBox(height: 20.0,),
                  Center(child: Text("Choose Yourself!! ",style:TextStyle(color: Colors.purple, fontSize:30.0, fontWeight: FontWeight.bold) ,)),


                  SizedBox(height: 30.0,),
                  GestureDetector(
                    onTap: ()
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUp()));
                    },
                    child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10.0),
                        decoration: BoxDecoration(
                            color: Colors.purple,borderRadius: BorderRadius.circular(10)
                        ),
                        width: MediaQuery.of(context).size.width,
                        child: Center(child: Text("User",style:TextStyle(color:Colors.white, fontSize: 20.0,fontWeight:FontWeight.bold)))
                    ),
                  ),
                  SizedBox(height: 30,),
                  GestureDetector(
                    onTap: ()
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AdminLogin()));
                    },
                    child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10.0),
                        decoration: BoxDecoration(
                            color: Colors.purple,borderRadius: BorderRadius.circular(10)
                        ),
                        width: MediaQuery.of(context).size.width,
                        child: Center(child: Text("Admin",style:TextStyle(color:Colors.white, fontSize: 20.0,fontWeight:FontWeight.bold)))
                    ),
                  )
                ],
              ),),
            )
          ],
        ),
      ),
    );
  }
}