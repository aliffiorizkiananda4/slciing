import 'package:booking_court/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'payment_method.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        title:Text("Order Summary",
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),),
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: const Color.fromARGB(255, 255, 255, 255)
            ),
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("futsal Court A", style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 16
                ),),
                Text(
                  "Indoor || Air Conditioned",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600
                  ),
                ),
                SizedBox(height: 15,),
                Row(
                  children: [
                    Icon(Icons.date_range_sharp),
                    SizedBox(width: 5,),
                    Text("Date",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700
                    ),),
                    Spacer(),
                    Text(
                      "4 May",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                  child: Center(
                    child: Divider(
                      color: Colors.black,
                      thickness: 1.2,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.hourglass_bottom),
                    SizedBox(width: 5,),
                    Text("Duration"),
                    Spacer(),
                    Text(
                      "1 Hour",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                  child: Center(
                    child: Divider(
                      color: Colors.black,
                      thickness: 1.2,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.discount),
                    SizedBox(width: 5,),
                    Text("Discount"),
                    Spacer(),
                    Text(
                      "Rp. 200.000",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Text("subtotal",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                      fontSize: 16
                    ),),
                    Spacer(),
                    Text(
                      "Rp. 3.800.000",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
                  SizedBox(
                    height: 10,
                    child: Center(
                    ),
                  ),
                   SizedBox(height: 10,),
                Row(
                  children: [
                    Text("Service Fee",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                      fontSize: 16
                    ),),
                    Spacer(),
                    Text(
                      "Rp. 100.000",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
                 SizedBox(
                    height: 10,
                    child: Center(
                    ),
                  ),
                   SizedBox(height: 10,),
                Row(
                  children: [
                    Text("Total",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                      fontSize: 16
                    ),),
                    Spacer(),
                    Text(
                      "Rp. 3.900.000",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
         SizedBox(height: 20,),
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
                    SizedBox(width: 5,),
                    Expanded( //Widget yang digunakan untuk mengisi ruang kosong
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Policy',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "Free Cancellation Policy For Only 5 Hours",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade50
                            ),
                          )                           
                        ],
                      )
                    )
                  ],
                ),
              ),
               Spacer(),
              CustomButton(
                textButton: "Choose Payment Method",
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethod(),));
                },
              )
        ],
      ),),
    );
  }
}