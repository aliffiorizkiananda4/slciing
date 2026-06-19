import 'package:booking_court/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {     
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey
                  ),
                ),
                SizedBox(height: 20),
                Text("Court Booking",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 24),),
                SizedBox(height: 10),
                Text(
                  "apa aja",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                CustomButton(textButton: "Start", onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));})
              ],
            ),
          ),
        )
      );
 }
}