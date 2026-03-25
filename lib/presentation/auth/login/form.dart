import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/auth/forget/forgetmain.dart';
import 'package:skinfirts/presentation/pages/Home/homepage.dart';
import 'package:skinfirts/presentation/shared/customButton.dart';
import 'package:skinfirts/presentation/shared/custombottombar.dart';
import 'package:skinfirts/presentation/shared/custominput.dart';

Widget forminput(
  bool showPass,
  Function() onTap,
  TextEditingController emailController,
  TextEditingController PasswordController,
  context,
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
          Align(
            alignment: AlignmentGeometry.topRight,
            child: RichText(
              text: TextSpan(
                text: "Forgot Password",
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // 👉 Add your navigation or action here
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const forgetPassword(),
                      ),
                    );
                  },
              ),
            ),
          ),
        ],
      ),

      SizedBox(height: 10),

      CustomButton(
        text: "Login",
        width: 300,
        height: 50,
        color: Color(0xff2260FF),
        textcolor: Colors.white,
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => bottomnavbar()),
          );
        },
      ),
    ],
  );
}
