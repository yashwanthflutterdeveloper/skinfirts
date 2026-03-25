import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/auth/forget/forgetmain.dart';
import 'package:skinfirts/presentation/pages/Home/homepage.dart';
import 'package:skinfirts/presentation/shared/customButton.dart';
import 'package:skinfirts/presentation/shared/custombottombar.dart';
import 'package:skinfirts/presentation/shared/custominput.dart';

Widget signupfilled(
    bool showPass,
    Function() onTap,
    TextEditingController emailController,
    TextEditingController PasswordController,
    TextEditingController Namecontroller,
    TextEditingController DOBcontroller,
    context
    ) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Email orMobile Number",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          commontextfield(
            suffix: Icon(Icons.email),
            label: "Email",
            hintText: "Enter your email",
            Inputtype: TextInputType.emailAddress,
            textColor: Color(0xff809CFF),
            BackgroundColor: Color(0xffECF1FF),
            width: double.infinity,
            height: 60,
            isPassword: false,
            controller: emailController,
          ),
          SizedBox(height: 20),
          Text(
            "Password",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          commontextfield(
            suffix: IconButton(
              onPressed: onTap,
              icon: Icon(
                // lowercase 'icon' instead of 'Icon'
                showPass ? Icons.visibility : Icons.visibility_off,
              ),
            ),
            label: "Password",
            hintText: "Enter your password",
            Inputtype: TextInputType.text,
            textColor: Color(0xff809CFF),
            BackgroundColor: Color(0xffECF1FF),
            width: double.infinity,
            height: 60,
            isPassword: showPass,
            controller: PasswordController,
          ),
          Text(
            "FullName",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          commontextfield(
            suffix: Icon(Icons.person),
            label: "Name",
            hintText: "Enter for fullname",
            Inputtype: TextInputType.name,
            textColor: Color(0xff809CFF),
            BackgroundColor: Color(0xffECF1FF),
            width: double.infinity,
            height: 60,
            isPassword: false,
            controller: Namecontroller,
          ),
          SizedBox(height: 20),
          Text(
            "Date of birth",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          commontextfield(
            suffix: Icon(Icons.calendar_month_sharp),
            label: "Date of birth",
            hintText: "ex :30-01-2000",
            Inputtype: TextInputType.datetime,
            textColor: Color(0xff809CFF),
            BackgroundColor: Color(0xffECF1FF),
            width: double.infinity,
            height: 60,
            isPassword: false,
            controller: DOBcontroller,
          ),
          SizedBox(height: 20),
        ],
      ),
      SizedBox(height: 10),
      RichText(
        text: TextSpan(
          text: "By continuing, you agree to \n",
          style: const TextStyle(color: Colors.black),
          children: [
            TextSpan(
              text: " Terms of Use",
              style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  // Navigate to Terms Page
                },
            ),
            const TextSpan(text: " and "),
            TextSpan(
              text: "Privacy Policy",
              style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  // Navigate to Privacy Page
                },
            ),
            const TextSpan(text: "."),
          ],
        ),
      ),
      SizedBox(height: 10),

      CustomButton(
        text: "Sign Up",
        width: 300,
        height: 50,
        color: Color(0xff2260FF),
        textcolor: Colors.white,
        onPressed: () {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => bottomnavbar(),),);
        },
      ),
    ],
  );
}
