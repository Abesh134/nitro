import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:module1/pages/category_products.dart';
import 'package:module1/pages/product_detail.dart';
import 'package:module1/pages/product_detail2.dart';
import 'package:module1/pages/product_detail3.dart';
import 'package:module1/pages/selectorderlist.dart';
import 'package:module1/services/shared_pref.dart';
import 'package:module1/widget/support_widget.dart';

import '../services/database.dart';
class Home extends StatefulWidget{
  const Home({super.key});
  State<Home> createState() => _HomeState();
}
class _HomeState extends State<Home> {
  bool search =false;

  List categories = [
    "images/headphone_icon.png",
    "images/laptop.png",
    "images/watch.png",
    "images/TV.png",
  ];
  List Categoryname =[
    "Headphones",
    "Laptop",
    "Watch",
    "TV",
  ];


  var queryResultSet = [];
  var tempSearchStore = [];
  TextEditingController searchcontroller= new TextEditingController();

  initiateSearch(value) {
    if (value.length == 0) {
      setState(() {
        queryResultSet = [];
        tempSearchStore = [];
      });
    }

    setState(() {
      search = true;
    });
    var capitalizedValue =  value.substring(0,1).toUpperCase()+value.substring(1);
    if(queryResultSet.isEmpty && value.length==1){
      DatabaseMethods().search(value).then((QuerySnapshot docs){
        for(int i=0;i<docs.docs.length;++i){
          queryResultSet.add(docs.docs[i].data());
        }
      });
    }
    else{
      tempSearchStore=[];
      queryResultSet.forEach((element){
        if(element['UpdatedName'].startsWith(capitalizedValue)){
          setState(() {
            tempSearchStore.add(element);
          });
        };
      });
    }
  }



  String? name, image;
  getthesharedpref() async{
    name= await SharedPreferenceHelper().getUserName();
    image= await SharedPreferenceHelper().getUserImage();
    setState(() {

    });
  }
 ontheload() async{
    await getthesharedpref();
    setState(() {

    });
 }
 @override
  void initState() {
    ontheload();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f2f2),
      body: name== null ? Center(child: CircularProgressIndicator()) : SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0,bottom: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hey,"+name!,
                        style: AppWidget.boldTextFeildStyle(),
                      ),
                      
                    ],
                  ),
                  ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                          "images/boy.png",
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover))
                ],
              ),
              SizedBox(height: 30.0,),
              Container(

                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(10)),
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                child: TextField(
                  controller: searchcontroller,
                  onChanged: (value){
                    initiateSearch(value.toUpperCase());
                  },
                  decoration: InputDecoration(border: InputBorder.none,
                      hintText: "Search Products",
                      hintStyle: AppWidget.LightTextFeildStyle(),
                      prefixIcon: search? GestureDetector(
                        onTap: (){
                          search=false;
                          tempSearchStore=[];
                          queryResultSet=[];
                          searchcontroller.text=" ";
                          setState(() {

                          });
                        },
                          child: Icon(Icons.close)):
                      Icon(
                         Icons.search, color: Colors.black,)),

                ),),
              SizedBox(height: 20.0,),

              search? ListView(
                padding: EdgeInsets.only(left: 10.0,right: 10.0),
                primary: false,
                shrinkWrap: true,
                children: tempSearchStore.map((element){
                  return buildResultCard(element);
                }).toList(),
              ) : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Categories",
                            style: AppWidget.semiboldTextFeildStyle()
                        ),
                        Text("see all",
                            style: TextStyle(color: Colors.purple,
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold)
                        ),
                      ],
                    ),
                  ),

              SizedBox(height: 20.0,),
              Row(
                children: [
                  Container(
                    height: 130,
                    padding:EdgeInsets.all(20) ,
                    margin: EdgeInsets.only(right: 20.0),
                    decoration: BoxDecoration(
                      color: Colors.purple, borderRadius: BorderRadius.circular(10),
                    ),


                    child:Center(
                      child: Text("All",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize:20.0,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),

                  ),
                  Expanded(child: Container(
                    height: 130,
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: categories.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return CategoryTile(image: categories[index],name: Categoryname[index],);
                        }),
                  ),
                  ),
                ],
              ),
              SizedBox(height: 20.0,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("All Products",
                      style: AppWidget.semiboldTextFeildStyle()
                  ),
                  Text("see all",
                      style: TextStyle(color: Colors.purple,
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold)
                  ),
                ],
              ),
              SizedBox(height: 20.0,),
              Container(

                height: 240,
                child: ListView(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  children: [
                    GestureDetector(
                      onTap: ()
                      {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context)=>ProductDetail1()));
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 20.0),
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                        child: Column(children: [
                          Image.asset("images/headphone2.png",height: 150,width: 150, fit:  BoxFit.cover, ),
                          Text("Headphone" , style:  AppWidget.semiboldTextFeildStyle(),),
                          SizedBox(height: 10.0,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("\$100", style: TextStyle(color: Colors.purple, fontSize: 22.0,fontWeight: FontWeight.bold ),),
                              SizedBox(width: 20.0,),
                              Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(7) ),
                                  child: Icon(Icons.add, color:  Colors.white,))
                            ],
                          )
                        ],),
                      ),
                    ),
                    GestureDetector(
                      onTap: ()
                      {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context)=>ProductDetail2()));
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 20.0),
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                        child: Column(children: [
                          Image.asset("images/watch2.png",height: 150,width: 150, fit:  BoxFit.cover, ),
                          Text("Apple Watch" , style:  AppWidget.semiboldTextFeildStyle(),),
                          SizedBox(height: 10.0,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("\$300", style: TextStyle(color: Colors.purple, fontSize: 22.0,fontWeight: FontWeight.bold ),),
                              SizedBox(width: 20.0,),
                              Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(7) ),
                                  child: Icon(Icons.add, color:  Colors.white,))
                            ],
                          )
                        ],),
                      ),
                    ),
                    GestureDetector(
                      onTap: ()
                      {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context)=>ProductDetail3()));
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                        child: Column(children: [
                          Image.asset("images/laptop2.png",height: 150,width: 150, fit:  BoxFit.cover, ),
                          Text("Laptop" , style:  AppWidget.semiboldTextFeildStyle(),),
                          SizedBox(height: 10.0,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("\$1000", style: TextStyle(color: Colors.purple, fontSize: 22.0,fontWeight: FontWeight.bold ),),
                              SizedBox(width: 20.0,),
                              Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(7) ),
                                  child: Icon(Icons.add, color:  Colors.white,))
                            ],
                          )
                        ],),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildResultCard (data){
    return GestureDetector(
      onTap: ()
      {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetail(detail: data["Details"], price: data["Price"], name: data["Name"],)));
      },
      child: Container(
        padding: EdgeInsets.only(left: 20.0),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        height: 100,
        child: Row(
          children: [
            ClipRRect(
               borderRadius: BorderRadius.circular(10),
                child: Image.asset("images/NITRO.png",height: 70,width: 70, fit:  BoxFit.cover, )),
            SizedBox(width: 20.0,),
            Text(data["Name"] , style:  AppWidget.semiboldTextFeildStyle(),),
          ],
        ),
      ),
    );
  }
}
class CategoryTile extends StatelessWidget{
  String image, name;
  CategoryTile({required this.image,  required this.name});

  Widget build (BuildContext context)
  {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryProduct(category: name)));
      },
      child: Container(
        padding:EdgeInsets.all(20) ,
        margin: EdgeInsets.only(right: 20.0),
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10),
        ),


        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              image,
              height: 50,
              width: 50,
              fit:  BoxFit.cover,
            ),

            Icon(Icons.arrow_forward)
          ],
        ),
      ),
    );
  }

}


