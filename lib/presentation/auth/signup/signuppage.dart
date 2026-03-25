import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/auth/signup/signupfield.dart';
import 'package:skinfirts/presentation/shared/signupicons.dart';

class signuppage extends StatefulWidget {
  const signuppage({super.key});

  @override
  State<signuppage> createState() => _signuppageState();
}

class _signuppageState extends State<signuppage> {
  bool showPass = false;
  TextEditingController signupemailcontroller = TextEditingController();
  TextEditingController signuppasswordcontroller = TextEditingController();
  TextEditingController Namecontroller = TextEditingController();
  TextEditingController DOBcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Account')),
      body: Center(
        child: Column(
          children: [
            signupfilled(
              showPass,
              () {
                setState(() {
                  showPass = !showPass;
                });
              },
              signupemailcontroller,
              signuppasswordcontroller,
              Namecontroller,
              DOBcontroller,
              context
            ),
            SizedBox(height: 20,),
            // Terms & Privacy (RichText)

            const SizedBox(height: 20),

            signupIcons(context)
          ],
        ),
      ),
    );
  }
}
