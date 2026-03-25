import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/auth/signup/signuppage.dart';

Widget signupIcons(BuildContext context){
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text("or sign up with"),
      SizedBox(height: 20,),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            child: Center(
              child: Image.asset("assets/icons/google.png",),
            ),
            width: 60,
            height: 60,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffCAD6FF)
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Container(
            child: Center( child: Image.asset("assets/icons/face.png"),),
            width: 60,
            height: 60,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffCAD6FF)
            ),),

          SizedBox(
            width: 10,
          ),
          Container(
            child: Center( child: Image.asset("assets/icons/fingerprint.png"),),
            width: 60,
            height: 60,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffCAD6FF)
            ),),
        ],),
      SizedBox(height: 20,),
      RichText(text: TextSpan(
          text: "Already Have an account ? ",
          style: const TextStyle(color: Colors.black, fontSize: 16),
          children: [
            TextSpan(
                text: "Log In",
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap=(){
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) =>  signuppage(),),);
                  }
            )
          ]
      ),

      ),
    ],
  );
}