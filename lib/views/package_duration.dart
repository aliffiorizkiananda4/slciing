import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'order_summary.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        title:Text("Package Duration",
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),),
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: ListView.separated(itemBuilder: (context,index){
        return InkWell(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => OrderSummary()));
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade600,width: 1.5),
              color: Colors.grey
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text("1 Hour", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                     fontSize: 16
                    ),),
                    Spacer(),
                    Text("Rp. 4.000.000", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                     fontSize: 16
                    ),),
                  ],
                ),
                SizedBox(height: 5,),
                 Row(
                  children: [
                    Text("per session ", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                     fontSize: 16
                    ),),
                    Spacer(),
                    Text("perfect for training", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                     fontSize: 16
                    ),),
                  ],
                )
              ],
            ),
          ),
        );
      }, separatorBuilder: (context, index){
        return SizedBox(height: 20,);
      }, itemCount: 3,),),
    );
  } 
}