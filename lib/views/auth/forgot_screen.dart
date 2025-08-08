import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shop_nest/core/widgets/auth_textfield.dart';

import '../../core/utils/utils.dart';
import '../../route/route_names.dart';
import '../../view_model/auth_view_model.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  final GlobalKey<FormState>_globalKey=GlobalKey<FormState>();
  final resetEmailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final authVM=Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.close, size: 30),
          ),
        ],
        title: Text(
          "Shop Nest",
          style: GoogleFonts.poppins(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _globalKey,
          child: Column(
            children: [
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.027),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Forgot Password",
                    style: GoogleFonts.poppins(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.027),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Enter you email to receive reset\ninstructions ",
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      color: Colors.blueGrey.shade400,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              AuthTextField(
                hintTitle: "Email",
                controller: resetEmailController,
                keyBoardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                      .hasMatch(value)) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 8,
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(double.infinity, 50),
                  ),
                  onPressed: () async{
                    if(_globalKey.currentState!.validate()){
                      bool success = await authVM.getResetLink(resetEmailController.text);

                      if (success) {
                        Utils.toastMessage("Password reset successfully!");
                        Navigator.pushReplacementNamed(context, RouteNames.login);
                      } else {
                        Utils.toastMessage(" failed. Please try again.");
                      }
                    } else {
                      Utils.toastMessage("Please fill all fields correctly.");
                    }

                    },

                  child: Text(
                    "Send Reset Link",
                    style: GoogleFonts.poppins(
                      fontSize: 17.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
