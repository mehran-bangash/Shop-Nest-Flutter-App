import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils {
  static void toastMessage(
      String message, {
        ToastGravity gravity = ToastGravity.BOTTOM,
      }) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: Colors.orange,
      toastLength: Toast.LENGTH_LONG,
      textColor: Colors.black,
      gravity: gravity, // Position (TOP, CENTER, BOTTOM)
    );
  }
}
