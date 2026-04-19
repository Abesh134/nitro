import 'dart:async';
import 'package:flutter/material.dart';
import 'package:module1/pages/login.dart';
import 'package:module1/pages/signup.dart';


class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return SplashState();
  }
}

class SplashState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: initScreen(context),
    );
  }

  startTime() async {
    var duration = new Duration(seconds: 6);
    return new Timer(duration, route);
  }

  route() {
    Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) => SignUp()
    )
    );
  }

  initScreen(BuildContext context) {
    AssetImage assetImage = AssetImage("images/cart.png");
    Image image = Image(
      image: assetImage,
      height: 200.0,
      width: 250.0,
    );

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
              color: new Color(0xff7990DD),
              gradient: LinearGradient(colors: [(new  Color(0xff7990DD)), new Color(0xff374ABE)],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft
              )
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: <Widget>[
            Container(
              child: image,
            ),
            Padding(padding: EdgeInsets.only(top: 20.0)),
            Text(
              "NITRO APP",
              style: TextStyle(
                  fontSize: 20.0,
                  color: Colors.white
              ),
            ),
            SizedBox(height: 10.0),
            Text(
              "Page will be redirected to Sign Up\nin a few seconds. Please wait...",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 20.0)),   // padding top for button
            CircularProgressIndicator(
              backgroundColor: Colors.white,
              strokeWidth: 3,
            )
          ],
        )
      ],
    );
  }
}