import 'package:flutter/material.dart';

import '../widget/support_widget.dart';

class ProductDetail1 extends StatefulWidget {
  const ProductDetail1({super.key});

  @override
  State<ProductDetail1> createState() => _ProductDetail1State();
}

class _ProductDetail1State extends State<ProductDetail1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F1),
      body: Container(
        padding: const EdgeInsets.only(top: 50.0, left: 20.0,bottom: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
                children:[ GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    

                   // child: const Icon(Icons.arrow_back_ios_new_outlined),
                  ),
                ),
                  Center(child: Image.asset("images/headphone2.png",height:400,)),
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
                      Text("Headphone",style: AppWidget.boldTextFeildStyle()),
                      Text("\$100",
                          style: TextStyle( color: Colors.purple,
                              fontSize: 23.0,
                              fontWeight: FontWeight.bold)
                      ),
                    ],
                  ),
                  SizedBox(height: 20.0,),
                  Text("Details",style:AppWidget.semiboldTextFeildStyle(),),
                  SizedBox(height: 20.0,),
                  Text("The product is excellent! It comes with a 1-year warranty. These headphones offer great sound quality, allowing you to hear even a person speaking softly"),
                  SizedBox(height: 30.0,),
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
