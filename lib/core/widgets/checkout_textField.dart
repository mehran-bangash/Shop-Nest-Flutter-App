import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CheckoutTextField extends StatelessWidget {
  const CheckoutTextField({
    super.key,
    this.validator,
    required this.hintTitle,
    required this.keyBoardType,
    required this.controller,
    this.textFieldHeight,
    this.textFiledWidth,

  });
   final String hintTitle;
   final TextEditingController controller;
   final double? textFiledWidth;
   final double? textFieldHeight;
  final TextInputType keyBoardType;
   final String? Function(String?)? validator;


  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.only(
        top: screenWidth * 0.04,
        left: screenWidth * 0.042,
        right: screenWidth * 0.042,
      ),
      child: Container(
        height:textFieldHeight ?? screenHeight*0.057,
        width:textFiledWidth?? screenWidth,
        decoration: BoxDecoration(
          border: Border.all(width: 1,color: Colors.grey),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: TextFormField(
          controller: controller,
          keyboardType: keyBoardType,
          validator: validator,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hintTitle,
            contentPadding: EdgeInsets.only(
              left: screenWidth * 0.03,
            ),
            hintStyle: GoogleFonts.poppins(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
        ),
      ),
    );
  }
}
