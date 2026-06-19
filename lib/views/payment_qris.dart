import 'package:booking_court/views/cash_payment.dart';
import 'package:booking_court/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentQris extends StatelessWidget {
  const PaymentQris({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        title:Text("Payment With QRIS",
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),),
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child:  Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Payment Amount", style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 18,),
              ),
              Text("Rp. 4.000.000", style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 20,),
              ),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.grey.shade200),
                child: Icon(Icons.qr_code_2_outlined, size: 200,),
              ),
              SizedBox(
                height: 20,
              ),
              Text("Scan To Pay", style: GoogleFonts.poppins( color: Colors.grey.shade600),
              ),
              Text("Point your camera at the QR code to scan and complete your payment", style: GoogleFonts.poppins( color: Colors.grey.shade600),
              ),
              SizedBox(height: 10,),
              Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec auctor, nisl eget ultricies lacinia, nunc nisl aliquam nisl, eget aliquam nunc nisl eget nunc.", style: GoogleFonts.poppins( color: Colors.grey.shade600),textAlign: TextAlign.center,),
              CustomButton(
                textButton: "Done",
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => BookingSuccessful()));
                },
              )
            ],
          ),
      ),
      ),
    );
  }
}