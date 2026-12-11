

import 'package:daily_tarot_app/components/bottom_action_button.dart';
import 'package:daily_tarot_app/components/default_background.dart';
import 'package:daily_tarot_app/screen/home_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => const MaterialApp(home: CounterPage());
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> with TickerProviderStateMixin{
  late final AnimationController ac;
  late final CurvedAnimation moonFade;
  late final CurvedAnimation titleFade;
  late final Animation<Offset> titleSlide;
  late final CurvedAnimation buttonFade;

  late final AnimationController mc;
  late final Animation<Offset> moonFloat;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ac = AnimationController(vsync: this, duration: Duration(seconds: 2));
    moonFade = CurvedAnimation(parent: ac, curve: Interval(0.0, 0.4));
    titleFade = CurvedAnimation(parent: ac, curve: Interval(0.3, 0.7));
    titleSlide = Tween<Offset>(begin: Offset(0.5, 0), end: Offset.zero)
    .animate(CurvedAnimation(parent: ac, curve: Interval(0.3, 0.7, curve: Curves.easeOut)));
    buttonFade = CurvedAnimation(parent: ac, curve: Interval(0.6, 1.0));

    mc = AnimationController(vsync: this, duration: Duration(seconds: 2));
    moonFloat = Tween<Offset>(begin: Offset.zero, end: Offset(0, 0.1))
    .animate(CurvedAnimation(parent: mc, curve: Curves.easeInOut));
    ac.forward();
    mc.repeat(reverse: true);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    ac.dispose();
    mc.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultBackground(
        child: Column(
          children: [
            SizedBox(height: 30,),
            FadeTransition(
              opacity: moonFade,
              child: SlideTransition(
                position: moonFloat,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset("assets/img/moon.png", width: 120,),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40,),
            SlideTransition(
              position: titleSlide,
              child: FadeTransition(
                opacity: titleFade,
                child: Column(
                  children: [
                    Image.asset("assets/img/Daily Tarot.png", width: 210,),
                    Image.asset("assets/img/graphic.png", width: 60,),
                  ],
                ),
              ),
            ),
            Spacer(),
            FadeTransition(
              opacity: buttonFade,
              child: BottomActionButton(img: false, title: "시작하기", checkedIcon: false, onTap: () => Navigator.pushAndRemoveUntil(context, PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) {
                return HomeScreen();
              },transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(position: Tween<Offset>(begin: Offset(0, 0.1), end: Offset.zero).animate(animation), child: child,),
                );
              },), (route) => false,)),
            ),
            SizedBox(height: 100,),
          ],
        ),
      ),
    );
  }
}