import 'dart:math';

import 'package:daily_tarot_app/components/clouds.dart';
import 'package:daily_tarot_app/components/default_background.dart';
import 'package:daily_tarot_app/components/out_line_button.dart';
import 'package:daily_tarot_app/modal/tarot_card.dart';
import 'package:daily_tarot_app/screen/home_screen.dart';
import 'package:flutter/material.dart';

class TarotResultScreen extends StatefulWidget {
  final TarotCard card;
  const TarotResultScreen({super.key, required this.card});

  @override
  State<TarotResultScreen> createState() => _TarotResultScreenState();
}

class _TarotResultScreenState extends State<TarotResultScreen> with TickerProviderStateMixin{
  late final AnimationController ac;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ac = AnimationController(vsync: this, duration: Duration(seconds: 1));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    ac.dispose();
    super.dispose();
  }

  String formatStorytelling(String text) {
    return text.replaceAll(". ", ".\n\n");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultBackground(child: Stack(
        children: [
          Column(
            children: [
              Transform(transform: Matrix4.rotationX(pi), alignment: Alignment.center, child: Clouds(),),
              Spacer(),
              Clouds(),
            ],
          ),
          Column(
            children: [
              SizedBox(height: 30,),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [Image.asset("assets/img/graphic.png", width: 60,)],),
              Text("카드풀이", style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: "M", fontWeight: FontWeight.w700), textAlign: TextAlign.center,),
              SizedBox(height: 270,),
              SizedBox(
                height: 290,
                child: Text(formatStorytelling(widget.card.storytelling), style: TextStyle(color: Colors.white, fontSize: 14, fontFamily: "N", fontWeight: FontWeight.w600, height: 1.5),),
              ),
              Spacer(),
              OutLineButton(title: "돌아가기", onTap: () => Navigator.pushAndRemoveUntil(context, PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) {
                return HomeScreen();
              }, transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child,);
              },), (route) => false,)),
              Spacer(),
            ],
          ),
          AnimatedBuilder(animation: ac, builder: (context, child) {
            return IgnorePointer(
              ignoring: ac.value == 1.0,
              child: child,
            );
          },child: AnimatedBuilder(animation: ac, builder: (context, child) {
            final t = Curves.easeOut.transform(ac.value);

          },),)
        ],
      ),),
    );
  }
}
