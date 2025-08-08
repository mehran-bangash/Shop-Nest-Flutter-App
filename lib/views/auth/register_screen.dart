import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shop_nest/core/utils/utils.dart';
import 'package:shop_nest/core/widgets/auth_textfield.dart';
import 'package:shop_nest/route/route_names.dart';
import 'package:shop_nest/view_model/auth_view_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final registerFullNameController = TextEditingController();
  final registerEmailController = TextEditingController();
  final registerPasswordController = TextEditingController();
  final registerConfirmPasswordController = TextEditingController();
 final GlobalKey<FormState>_globalKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final authVM=Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(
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
              Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Sign Up ",
                  style: GoogleFonts.poppins(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Create a new account",
                  style: GoogleFonts.poppins(
                    fontSize: 16.sp,
                    color: Colors.cyanAccent.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              AuthTextField(
                hintTitle: "Full Name",
                controller: registerFullNameController,
                keyBoardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Full Name is required';
                  }
                  return null;
                },
              ),
              AuthTextField(
                hintTitle: "Email",
                controller:registerEmailController,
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
              AuthTextField(
                hintTitle: "Password",
                controller: registerPasswordController,
                keyBoardType: TextInputType.text,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              AuthTextField(
                hintTitle: "Confirm Password",
                controller: registerConfirmPasswordController,
                keyBoardType: TextInputType.text,
                isPassword: true,
                validator: (value) {
                  if (value == null || value != registerPasswordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(double.infinity, 50),
                  ),
                  onPressed: () async {
                    if (_globalKey.currentState!.validate()) {
                      bool success = await authVM.getRegister(registerEmailController.text,registerPasswordController.text);

                      if (success) {
                        Utils.toastMessage("Account created successfully!");
                          Navigator.pushReplacementNamed(context, RouteNames.productCatalog);
                      } else {
                        Utils.toastMessage("Registration failed. Please try again.");
                      }
                    } else {
                      Utils.toastMessage("Please fill all fields correctly.");
                    }
                  },

                  child: Text(
                    "Create Account",
                    style: GoogleFonts.poppins(
                      fontSize: 17.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacementNamed(context, RouteNames.login);
                },
                child: Padding(
                  padding: EdgeInsets.only(left: screenWidth * 0.2, top: screenHeight * 0.01),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(
                            text: "Already have an account? ",
                            style: TextStyle(color: Colors.black),
                          ),
                          TextSpan(
                            text: "Login now",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )



            ],
          ),
        ),
      ),
    );
  }
}
