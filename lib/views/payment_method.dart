import 'package:booking_court/views/cash_payment.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'payment_qris.dart';

// Tambahin page baru buat cash
class PaymentCash extends StatelessWidget {
  const PaymentCash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cash Payment",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        ),
      ),
      body: Center(
        child: Text(
          "Pay at location",
          style: GoogleFonts.poppins(fontSize: 16),
        ),
      ),
    );
  }
}

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Payment Method",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Choose your payment",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600, fontSize: 18),
              ),
               SizedBox(height: 5),
              Text(
                "Select your preferred payment method",
                style: GoogleFonts.poppins(color: Colors.grey.shade600),
              ),
              SizedBox(height: 20),
              
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingSuccessful(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: Colors.grey.shade600, width: 1.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding:  EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child:  Icon(Icons.wallet, size: 28),
                          ),
                           SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Cash Payment",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    color: Colors.grey),
                              ),
                              Text(
                                "Pay on location",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Colors.grey),
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                        child: Divider(),
                      ),
                      Text(
                        "Pay with cash when you arrive at the location",
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: Colors.grey),
                      )
                    ],
                  ),
                ),
              ),

               SizedBox(height: 20),

              // QRIS PAYMENT
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>  PaymentQris(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding:  EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: Colors.grey.shade600, width: 1.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child:
                                 Icon(Icons.qr_code_2_outlined, size: 28),
                          ),
                           SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Payment via QRIS",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    color: Colors.grey),
                              ),
                              Text(
                                "Digital Payment",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Colors.grey),
                              ),
                            ],
                          )
                        ],
                      ),
                       SizedBox(
                        height: 20,
                        child: Divider(),
                      ),
                      Text(
                        "Pay using QR code before arriving",
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: Colors.grey),
                      )
                    ],
                  ),
                ),
              ),

               SizedBox(height: 20),

              // INFO
              Container(
                width: double.infinity,
                padding:  EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.grey.shade200,
                ),
                child: Row(
                  children: <Widget>[
                     Icon(Icons.info),
                     SizedBox(width: 5),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Policy',
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500),
                          ),
                          Text(
                            "Your payment method can't be changed after completing the order",
                            style: GoogleFonts.poppins(color: Colors.black),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}