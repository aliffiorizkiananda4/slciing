import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final double heightButton;
  final double widthButton;
  final VoidCallback onPressed;

  const CustomButton({super.key,
  required this.textButton,
  required this.onPressed,
  this.heightButton = 50,
  this.widthButton = double.infinity});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightButton,
      width: widthButton,
      child: ElevatedButton(onPressed: onPressed, style: ElevatedButton.styleFrom(backgroundColor: Colors.black, elevation: 2, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))), child: Text(textButton, style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        color: Colors.white,
        fontSize: 16,
      ),)),
      
    );
  }
}