import 'package:flutter/material.dart';


class MySoulCard extends StatefulWidget {
  final int cardNum;
  final DateTime birth;
  const MySoulCard({super.key, required this.cardNum, required this.birth});

  @override
  State<MySoulCard> createState() => _MySoulCardState();
}

class _MySoulCardState extends State<MySoulCard> with TickerProviderStateMixin{
  late final year = widget.birth.year;
  late final month = widget.birth.month;
  late final day = widget.birth.day;

  late final AnimationController ac;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ac = AnimationController(vsync: this, duration: Duration(seconds: 1));
    Future.delayed(Duration(seconds: 1), () => ac.forward());
  }

  @override
  void dispose() {
    // TODO: implement dispose
    ac.dispose();
    super.dispose();
  }
  
  String formatStroytelling(String text) {
    return text.replaceAll(from, replace)
  }
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
