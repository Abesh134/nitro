import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:module1/pages/onboarding.dart';
import 'package:module1/services/shared_pref.dart';
import 'package:module1/widget/support_widget.dart';
import 'package:random_string/random_string.dart';

import '../services/auth.dart';

class Profile extends StatefulWidget{
  const Profile ({super.key});
  State<Profile> createState() => _ProfileState();
}
class _ProfileState extends State<Profile>{
  String? image, name, email;
  final ImagePicker _picker =ImagePicker();
  File ? selectdImage;
  getthesharedpref() async {
    image = await SharedPreferenceHelper().getUserImage();
    name = await SharedPreferenceHelper().getUserName();
    email = await SharedPreferenceHelper().getUserEmail();
    setState(() {

    });
  }
  void initState() {
    getthesharedpref();
    super.initState();
  }

  Future getImage() async{
    var image = await _picker.pickImage(source: ImageSource.gallery);
    selectdImage=File(image!.path);
    uploadItem();
    setState(() {

    });

  }
  uploadItem() async{
    if(selectdImage!=null )
    {
      String addId= randomAlphaNumeric(10);
      Reference firebaseStorageRef = FirebaseStorage.instance.ref().child("blogImage").child(addId);

    }
  }

  Widget build (BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xfff2f2f2),
        title: Center(
          child: Text(
            "Profile",
            style: AppWidget.boldTextFeildStyle(),
          ),
        ),
      ),

      backgroundColor: Color(0xfff2f2f2),
      body: name == null? Center(
          child: CircularProgressIndicator()) : Container(
        child: Column(
          children: [
            selectdImage!= null?  GestureDetector(
              onTap: (){
                getImage();
              },
              child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.file(
                        selectdImage!,
                        height: 150,
                        width: 150,
                        fit: BoxFit.cover),
                  ),

              ),
            ):
        GestureDetector(
          onTap: ()
          {
            getImage();
          },
          child:  Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: Image.asset(
                "images/boy.png",
                    height: 150,
                    width: 150,
                    fit: BoxFit.cover),
              ),
            ),
          ),
            SizedBox(height: 20.0,),
            Container(
              margin: EdgeInsets.only(left:40.0,right:20.0),
              child: Material(
                elevation:3.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                  child: Row(children: [
                    Icon(Icons.person_outline,size: 35.0,),
                    SizedBox(width: 10.0,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Name",style:AppWidget.LightTextFeildStyle(),),
                        Text(name!,style:AppWidget.semiboldTextFeildStyle(),
                        ),
                      ],
                    )
                  ]),
                ),
              ),
            ),
            SizedBox(height: 20.0,),
            Container(
              margin: EdgeInsets.only(left:40.0,right:20.0),
              child: Material(
                elevation:3.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                  child: Row(children: [
                    Icon(Icons.mail_outline,size: 35.0,),
                    SizedBox(width: 10.0,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Email",style:AppWidget.LightTextFeildStyle(),),
                        Text(email!,style:AppWidget.semiboldTextFeildStyle(),
                        ),
                      ],
                    )
                  ]),
                ),
              ),
            ), SizedBox(height: 20.0,),
            GestureDetector(
              onTap: ()async{
                await AuthMethod().Signout().then((value){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Onboarding()));
                });

              },
              child: Container(
                margin: EdgeInsets.only(left:40.0,right:20.0),
                child: Material(
                  elevation:3.0,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Icon(Icons.logout,size: 35.0,),
                      SizedBox(width: 10.0,),
                      Text("LogOut",style: AppWidget.semiboldTextFeildStyle(),),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios_outlined)
                    ]),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.0,),
            GestureDetector(
              onTap: ()async{
                await AuthMethod().deleteuser().then((value){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Onboarding()));
                });
              },
              child: Container(
                margin: EdgeInsets.only(left:40.0,right:20.0),
                child: Material(
                  elevation:3.0,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Icon(Icons.delete_outline,size: 35.0,),
                      SizedBox(width: 10.0,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Delete Account",style:AppWidget.LightTextFeildStyle(),),
                          Text(name!,style:AppWidget.semiboldTextFeildStyle(),
                          ),
                        ],
                      )
                    ]),
                  ),
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
