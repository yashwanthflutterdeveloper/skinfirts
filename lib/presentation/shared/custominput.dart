import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class commontextfield extends StatelessWidget {
  final String label;
  final String hintText;
  final TextInputType Inputtype;
  final Color textColor;
  final Color BackgroundColor;
  final double width;
  final double height;
  final bool isPassword;
  final TextEditingController controller;
  final Widget suffix;

  const commontextfield({
    Key? key,
    required this.label,
    required this.hintText,
    required this.Inputtype,
    required this.textColor,
    required this.BackgroundColor,
    required this.width,
    required this.height,
    this.isPassword = false,
    required this.controller,
    required this.suffix,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextField(
        controller: controller,
        keyboardType: Inputtype,
        obscureText: isPassword,
        style: TextStyle(
          color: textColor,
        ),
        decoration: InputDecoration(
          labelText: label,
          hintText: hintText,
          filled: true,
          fillColor: BackgroundColor,
          suffixIcon: Padding(padding: EdgeInsets.all(10),
            child: suffix),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide(color: Colors.transparent,style: BorderStyle.none),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide(color: Colors.transparent,style: BorderStyle.none),
          ),

        ),
      ),
    );
  }
}
