import 'dart:async';

import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/pages/onboarding.dart';
import 'package:skinfirts/presentation/shared/logodisplay.dart';
class splashmainpage extends StatefulWidget {
  const splashmainpage({super.key});

  @override
  State<splashmainpage> createState() => _splashmainpageState();
}

class _splashmainpageState extends State<splashmainpage> {
  @override
  void initState(){
    super.initState();{
      Timer(const Duration(seconds: 3),(){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => onboarding(),),);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.blue,
      body: logolandpage()
    );
  }
}
