import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double textSize;
  final FontWeight fontWeight; 
  final Color color;           
  final TextStyle? textStyle;

  const CustomText({
    super.key, 
    required this.text, 
    this.textSize = 14.0,           
    this.fontWeight = FontWeight.normal, 
    this.color = Colors.black,      
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.roboto(
        fontSize: textSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}