import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget logolandpage() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset("assets/logo/Group 91.png"),
        SizedBox(height: 20),
        Text("Skin", style: TextStyle(fontSize: 50, color: Colors.white)),
        Text("Firts", style: TextStyle(fontSize: 50, color: Colors.white)),
        SizedBox(height: 20),
        Text(
          "Dermotology Center",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
