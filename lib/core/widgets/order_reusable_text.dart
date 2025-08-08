import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OrderReusableText extends StatelessWidget {
  const OrderReusableText({
    super.key, required this.title, required this.subtitle,

  });

  final String title;
  final String subtitle;




  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: screenWidth*0.05,top: screenHeight*0.02,right: screenWidth*0.02),
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: screenWidth*0.05,right: screenWidth*0.02),
          child: Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 15.sp,
              color: Colors.blueGrey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),


      ],);
  }
}
