import 'dart:convert';

import 'package:daily_tarot_app/screen/home_screen.dart';
import 'package:daily_tarot_app/screen/on_boarding_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async{

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}


