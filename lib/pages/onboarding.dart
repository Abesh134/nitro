import 'package:flutter/material.dart';
import 'package:module1/pages/signup.dart';
import 'package:module1/pages/whoareyou.dart';
import 'package:page_transition/page_transition.dart';
import 'package:swipeable_button_view/swipeable_button_view.dart';
import 'package:module1/widget/support_widget.dart';
class Onboarding extends StatefulWidget{
  const Onboarding ({super.key});

  State<Onboarding> createState () => _OnboardingState();

}

class _OnboardingState extends State<Onboarding>{
  bool isFinished =false;
  Widget build (BuildContext context){
    return Scaffold(
        body: SingleChildScrollView(
        child: Container(
        margin: EdgeInsets.only(top: 100.0,left: 10.0, right: 20.0, bottom: 40.0),

    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

    Image.asset("images/NITRO.png"),
      Center(
        child: Text("Nitro Cart", style: TextStyle(color: Colors.purple, fontSize:50.0, fontWeight: FontWeight.bold) ,
        ),
      ),
      SizedBox(height: 20.0,),

        Center(
          child: Text( "-Your Ultimate shopping \n            destination!", style:
          AppWidget.LightTextFeildStyle(),
          ),
        ),
      SizedBox(height: 40.0,),
      Padding(
        padding: const EdgeInsets.all(50),

        child: Center(
            child: SwipeableButtonView(

              onWaitingProcess: ()
              {
                Future.delayed(const Duration(seconds: 3),
                        ()=> setState(()  => isFinished= true));
              },
              isFinished: isFinished,
              onFinish: () async {
                await Navigator.push(
                    context,
                    PageTransition(
                        type: PageTransitionType.fade,
                        child:  const Choose()
                    ));
                setState(() => isFinished= false);
              },
              activeColor: Colors.purple,
              buttonWidget: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey,),
              buttonText: 'Next',
              buttontextstyle: const TextStyle(fontSize: 25, color: Colors.white),)),
      ),
    ]
      )

    )
    )
    );



  }
}