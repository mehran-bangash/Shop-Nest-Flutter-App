import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/utils/utils.dart';
import '../../core/widgets/auth_textfield.dart';
import '../../route/route_names.dart';
import '../../view_model/auth_view_model.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();
  final GlobalKey<FormState>_globalKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final authVM=Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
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
              Container(
                height: screenHeight*0.35,
                width: screenWidth,
               decoration: BoxDecoration(
               ),
                child: Image.asset("assets/images/logo.PNG",fit: BoxFit.cover,),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Welcome Back",
                  style: GoogleFonts.poppins(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AuthTextField(
                hintTitle: "Email",
                controller: loginEmailController,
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
                controller: loginPasswordController,
                keyBoardType: TextInputType.text,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacementNamed(context, RouteNames.forgot);
                },
                child: Padding(
                  padding:  EdgeInsets.only(left: screenWidth*0.035,top: screenHeight*0.018),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Forgot Password",
                      style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        color: Colors.blue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(double.infinity, 50),
                  ),
                  onPressed: () async{
                    if(_globalKey.currentState!.validate()){
                      bool success = await authVM.getLogin(loginEmailController.text,loginPasswordController.text);

                      if (success) {
                        Utils.toastMessage("Login successfully!");
                        Navigator.pushReplacementNamed(context, RouteNames.productCatalog);
                      } else {
                        Utils.toastMessage("Login failed. Please try again.");
                      }
                    } else {
                      Utils.toastMessage("Please fill all fields correctly.");
                    }
                    },
                  child: Text(
                    "Login",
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
                  Navigator.pushReplacementNamed(context, RouteNames.register);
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
                            text: "Do not have an account? ",
                            style: TextStyle(color: Colors.black),
                          ),
                          TextSpan(
                            text: "Sign Up",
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
