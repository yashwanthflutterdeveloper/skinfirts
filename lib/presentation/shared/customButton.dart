import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double width;
  final double height;
  final Color color;
  final VoidCallback onPressed;
  final Color textcolor;

  const CustomButton({
    Key? key,
    required this.text,
    required this.width,
    required this.height,
    required this.color,
    required this.onPressed,
    required this.textcolor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,          // button background color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40), // rounded corners
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            color:textcolor,           // text color
            fontSize: 16,                  // text size
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
