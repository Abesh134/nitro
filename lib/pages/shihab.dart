import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../pages/login.dart';
import 'login.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen1(),
    );
  }
}

class SplashScreen1 extends StatefulWidget {
  const SplashScreen1({super.key});

  @override
  State<SplashScreen1> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen1> {
  @override
  void initState() {
    super.initState();


    Future.delayed(Duration(seconds: 6), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => Login(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOut;

            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);

            return SlideTransition(position: offsetAnimation, child: child);
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue.withOpacity(0.3),
                ),
              )
                  .animate()
                  .scaleXY(end: 10, duration: 2.seconds)
                  .fadeOut(duration: 2.seconds)
                  .then()
                  .scaleXY(end: 3, duration: 1.seconds)
                  .then()
                  .scaleXY(end: 1, duration: 1.seconds),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'images/NITRO.png',
                    width: 300,
                  )
                      .animate()
                      .fadeIn(duration: 3.seconds)
                      .slideY(begin: 1, end: 0, duration: 1.5.seconds, curve: Curves.easeOutBack)
                      .then()
                      .scaleXY(end: 1.2, duration: 800.milliseconds)
                      .then()
                      .scaleXY(end: 1, duration: 800.milliseconds)
                      .then(delay: 500.milliseconds)
                      .rotate(begin: 0, end: 0.1, duration: 500.milliseconds)
                      .then()
                      .rotate(end: -0.1, duration: 500.milliseconds)
                      .then()
                      .rotate(end: 0, duration: 500.milliseconds)
                      .shake(hz: 3, duration: 1.seconds) // Subtle shake effect
                      .then(delay: 1.seconds)
                      .scaleXY(end: 5, duration: 2.seconds, curve: Curves.easeInOut),


                  Container(
                    margin: EdgeInsets.only(top: 16),
                    height: 2,
                    width: 0,
                    color: Colors.white,
                  )
                      .animate()
                      .scaleXY(end: 5, duration: 2.seconds, curve: Curves.easeInOut)
                      .then(delay: 500.milliseconds),
                  SizedBox(height: 20),
                  Text(
                    "Welcome to Nitro Cart",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  )
                      .animate()
                      .fadeOut(duration: 2.seconds, delay: 1.5.seconds)
                      .slideY(begin: 0.5, end: 0, duration: 1.seconds, curve: Curves.easeOut)
                      .then()
                      .shake(hz: 1, duration: 1.seconds),


                  SizedBox(height: 10),


                  Text(
                    "Best Shopping Experience",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 4.seconds, delay: 2.seconds)
                      .slideY(begin: 0.5, end: 0, duration: 1.5.seconds, curve: Curves.easeOut)
                      .then()
                      .rotate(begin: 0, end: 0.05, duration: 500.milliseconds)
                      .then()
                      .rotate(end: -0.05, duration: 500.milliseconds)
                      .then()
                      .shake(hz: 0.5, duration: 1.seconds)
                      .then()
                      .rotate(end: 0, duration: 500.milliseconds)
                      .then()
                      .shake(hz: 1, duration: 1.seconds),
                ],
              ),
            ),

          ],

        ),

      ),
    ).animate().fadeIn(duration: 1.seconds);
  }
}