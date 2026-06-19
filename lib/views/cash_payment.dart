import 'package:booking_court/views/home_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookingSuccessful extends StatelessWidget {
  const BookingSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Cash Payment",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
              ),
              child: Icon(
                Icons.check,
                size: 60,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Booking Successful",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Your booking has been confirmed.",
              style: GoogleFonts.poppins(color: Colors.grey.shade600),
            ),

            SizedBox(height: 25),

            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Futsal Court A",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Indoor • Air Conditioned",
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                        ),
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Text(
                            "Date",
                            style: GoogleFonts.poppins(color: Colors.grey.shade700),
                          ),
                          Spacer(),
                          Text(
                            "4 May",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      Divider(),

                      Row(
                        children: [
                          Text(
                            "Duration",
                            style: GoogleFonts.poppins(color: Colors.grey.shade700),
                          ),
                          Spacer(),
                          Text(
                            "1 Hour",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      Divider(),

                      Row(
                        children: [
                          Text(
                            "Discount",
                            style: GoogleFonts.poppins(color: Colors.grey.shade700),
                          ),
                          Spacer(),
                          Text(
                            "Rp. 200.000",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Text(
                            "Subtotal",
                            style: GoogleFonts.poppins(color: Colors.grey.shade700),
                          ),
                          Spacer(),
                          Text(
                            "Rp. 3.800.000",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),

                      SizedBox(height: 8),

                      Row(
                        children: [
                          Text(
                            "Service Fee",
                            style: GoogleFonts.poppins(color: Colors.grey.shade700),
                          ),
                          Spacer(),
                          Text(
                            "Rp. 100.000",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      Row(
                        children: [
                          Text(
                            "Total",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Rp. 3.900.000",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
            SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {},
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      padding: EdgeInsets.symmetric(vertical: 14,horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30), // biar pill
      ),
      elevation: 0,
    ),
    child: Text(
      "Download Receipt",
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
),
            
            SizedBox(height: 20),
            SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.grey.shade300,
      padding: EdgeInsets.symmetric(vertical: 14,horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30), // biar pill
      ),
      elevation: 0,
    ),
    child: Text(
      "Back to Home",
      style: GoogleFonts.poppins(
        color: const Color.fromARGB(255, 0, 0, 0),
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
)
          ],
        ),
      ),
    );
  }
}