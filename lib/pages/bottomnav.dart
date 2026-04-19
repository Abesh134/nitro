/*import 'package:flutter/material.dart';
import 'package:module1/pages/home.dart';
import 'package:module1/pages/order.dart';
import 'package:module1/pages/profile.dart';


class BottomNav extends StatefulWidget{
  const BottomNav({super.key});
  State<BottomNav> createState() => _BottomNavState();
}
class _BottomNavState extends State<BottomNav>{
  late List<Widget> pages;

  late Home HomePage;
  late Order order;
  late Profile profile;
  int currentTabIndex =0;

  @override
  void initState() {
    // TODO: implement initState
    HomePage= Home();
    order= Order();
    profile = Profile();
    pages= [HomePage, order, profile];
    super.initState();
  }

  Widget build (BuildContext context)
  {
    return Scaffold(
      // bottomNavigationBar: CurvedNavigationBar(items: [Icon(Icons.home_outlined, color:  Colors.white,)]),
    );
  }
}*/
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:module1/pages/home.dart';
import 'package:module1/pages/order.dart';
import 'package:module1/pages/profile.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late List<Widget> pages;

  late Home HomePage;
  late Order order;
  late Profile profile;
  int currentTabIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    HomePage = Home();
    order = Order();
    profile = Profile();
    pages = [HomePage, order, profile];
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
          height: 50,
          backgroundColor: Colors.white,
          color:Colors.purple,
          animationDuration: Duration(microseconds: 500),
          onTap: (int index)
          {
            setState(() {
              currentTabIndex=index;
            });
          },


          items: [
            Icon(
              Icons.home_outlined,
              color: Colors.white,
            ),
            Icon(
              Icons.shopping_bag_outlined,
              color: Colors.white,
            ),
            Icon(
              Icons.person_outlined,
              color: Colors.white,
            )
          ]),

      body: pages[currentTabIndex],
      // bottomNavigationBar: CurvedNavigationBar(items: [Icon(Icons.home_outlined, color:  Colors.white,)]),
    );
  }
}
