import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skinfirts/presentation/auth/login/loginpage.dart';
import 'package:skinfirts/presentation/auth/signup/signuppage.dart';
import 'package:skinfirts/presentation/shared/customButton.dart';

class onboarding extends StatefulWidget {
  const onboarding({super.key});

  @override
  State<onboarding> createState() => _onboardingState();
}

class _onboardingState extends State<onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/logo/logo_name.svg',
              height: 300,
              width: 300,
            ),
            SizedBox(height: 150),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ",
              textAlign: TextAlign.center,
              style: TextStyle(),
            ),
            SizedBox(height: 40),
            CustomButton(
              text: "Login",
              width: 250,
              height: 60,
              color: Color(0xff2260FF),
              textcolor: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => loginpage()),
                );
              },
            ),

            SizedBox(height: 10),
            CustomButton(
              text: "signUp",
              width: 250,
              height: 60,
              color: Color(0xffCAD6FF),
              textcolor: Color(0xff2260FF),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => signuppage()),
                );

              },
            ),
          ],
        ),
      ),
    );
  }
}
