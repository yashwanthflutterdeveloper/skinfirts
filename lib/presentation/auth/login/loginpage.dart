import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/auth/login/form.dart';
import 'package:skinfirts/presentation/shared/loginIcons.dart';
class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  bool showPass = false;
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Log In")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome",
              style: TextStyle(
                color: Color(0xff2260FF),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ",
            ),
            SizedBox(height: 40),
            forminput(showPass, (){
              setState(() {
                showPass =!showPass;

              });
            }, emailcontroller, passwordcontroller, context),

            SizedBox(height: 20,),
            loginIcons(context)
          ],
        ),

      ),
    );
  }
}
