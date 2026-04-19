import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:module1/pages/selectorderlist.dart';
import 'package:module1/services/database.dart';
import 'package:module1/widget/support_widget.dart';

class CategoryProduct extends StatefulWidget{
  String category;
  CategoryProduct({required this.category});
  State<CategoryProduct> createState() => _CategoryProductState();
}
class _CategoryProductState extends State<CategoryProduct>{
  Stream? CategoryStream;

 getontheload() async{
   CategoryStream = await DatabaseMethods().getProducts(widget.category);
   setState(() {

   });
 }
 void initState(){
   getontheload();
   super.initState();
 }


  Widget allProducts(){
    return StreamBuilder(stream: CategoryStream, builder: (context, AsyncSnapshot snapshot  ) {
       return snapshot.hasData? GridView.builder(
           padding:EdgeInsets.zero ,

           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.6, mainAxisSpacing: 10,crossAxisSpacing: 10),itemCount: snapshot.data.docs.length, itemBuilder: (context, index){
             DocumentSnapshot ds =snapshot.data.docs[index];
             return Container(

               padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
               decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
               child: Column(
                 crossAxisAlignment:CrossAxisAlignment.start,
                 children: [

                 Image.asset("images/NITRO.png",height: 150,width: 150, fit:  BoxFit.cover, ),
                 SizedBox(height: 5.0,),
                 Text(
                 ds["Name"],
                   style:  AppWidget.semiboldTextFeildStyle(),),
                Spacer(),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text(
                       "\$"+ ds["Price"],
                       style: TextStyle(color: Colors.purple, fontSize: 20.0,fontWeight: FontWeight.bold ),),
                     SizedBox(width: 10.0,),
                     GestureDetector(
                       onTap: (){
                         Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetail(detail: ds["Details"],
                           
                           name: ds["Name"],
                           price: ds["Price"],)));
                       },
                       child: Container(
                           padding: EdgeInsets.all(5),
                           decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(7) ),
                           child: Icon(Icons.add, color:  Colors.white,)),
                     )
                   ],
                 )
               ],),
             );
       } ) : Container();
    });
  }




  Widget build (BuildContext context)
  {
    return Scaffold(
      backgroundColor: Color(0xfff2f2f2),
      appBar: AppBar(backgroundColor: Color(0xfff2f2f2),),
      body: Container(
        margin: EdgeInsets.only(left: 20.0,right: 20.0),
        child: Column(
          children: [
           Expanded(
               child: allProducts()),
          ],
        ),
      ),
    );
  }
}