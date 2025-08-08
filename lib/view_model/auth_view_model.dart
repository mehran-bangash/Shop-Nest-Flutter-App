import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shop_nest/services/auth_services.dart';

import '../core/utils/utils.dart';

class AuthViewModel extends ChangeNotifier{



  final AuthServices _authServices=AuthServices.authServices;


  Future<bool> getRegister(String email,String password) async {
    try {
      User? user = await _authServices.register(
        email,
        password,
      );
      return user != null;
    } catch (e) {
      Utils.toastMessage("Registration failed: $e");
      return false;
    }
  }
  Future<bool> getLogin(String email,String password) async {
    try {
      bool check = await _authServices.login(
        email,
        password,
      );
      return check;
    } catch (e) {
      Utils.toastMessage("Login failed: $e");
      return false;
    }
  }
  Future<bool> getResetLink(String email)async{
    try {
      bool check = await _authServices.forgotPassword(
    email,
    );
    return check;
    } catch (e) {
    Utils.toastMessage("Reset Link failed: $e");
    return false;
    }



  }






}






