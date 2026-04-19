import 'package:flutter/material.dart';
import 'package:module1/pages/category_products.dart';

import '../widget/support_widget.dart';

class ProductDetail extends StatefulWidget {
  String name,detail,price;
  ProductDetail({required this.detail,required this.name,required this.price});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F1),
      body: Container(
          padding: const EdgeInsets.only(top: 50.0, left: 20.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          Stack(
          children:[ GestureDetector(
          onTap: () {
           Navigator.pop(context);
      },
          child: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.only(left: 5.0),
              padding: const EdgeInsets.all(10),
              /*decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(30)),
                 child: const Icon(Icons.arrow_back_ios_new_outlined),*/
              ),
          ),
          ),
          Center(child: Image.asset("images/NITRO.png",height:400,)),
          ] ),
      Expanded(

        child: Container(
          margin: EdgeInsets.only(left: 5.0,right: 20),
          padding: EdgeInsets.only(top: 20.0,left: 20.0,right: 20.0),
          decoration: BoxDecoration(
              color:Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
          ),
          width: MediaQuery.of(context).size.width,child : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.name,style: AppWidget.boldTextFeildStyle()),
                Text("\$"+widget.price,
                    style: TextStyle( color: Colors.purple,
                        fontSize: 23.0,
                        fontWeight: FontWeight.bold)
                ),
              ],
            ),
            SizedBox(height: 20.0,),
            Text("Details",style:AppWidget.semiboldTextFeildStyle(),),
            SizedBox(height: 20.0,),
            Text(widget.detail),
            SizedBox(height: 20.0,),
            Container(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                    color: Colors.purple,borderRadius: BorderRadius.circular(10)
                ),
                width: MediaQuery.of(context).size.width,
                child: Center(child: Text("Buy Now!",style:TextStyle(color:Colors.white, fontSize: 20.0,fontWeight:FontWeight.bold)))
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