import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import '../core/utils/utils.dart';

class StripeService {
  StripeService._();

  static final StripeService instance = StripeService._();
  Map<String, dynamic>? paymentIntent;

  Future<bool> makePayment(String amount) async {
    print("🟡 makePayment STARTED with amount: $amount");

    try {
      paymentIntent = await createPayment(amount, "USD");

      if (paymentIntent == null) {
        print("🔴 Failed to create payment intent");
        Utils.toastMessage("Failed to create payment intent");
        return false;
      }

      print("🟢 PaymentIntent created: $paymentIntent");

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntent!['client_secret'],
          style: ThemeMode.dark,
          merchantDisplayName: "Mehran Ali",
        ),
      );

      print("🟢 Payment sheet initialized");

      bool result = await displayPaymentSheet();
      print("🟢 Payment result from sheet: $result");
      return result;

    } catch (e) {
      print("🔴 Exception in makePayment: $e");
      Utils.toastMessage("Payment failed: ${e.toString()}");
      return false;
    }
  }

  Future<Map<String, dynamic>?> createPayment(String amount, String currency) async {
    print("🟡 createPayment called for amount: $amount, currency: $currency");

    try {
      final calculatedAmount = calculateAmount(amount);
      print("🔵 Calculated Stripe amount (in cents): $calculatedAmount");

      final body = {
        'amount': calculatedAmount.toString(),
        'currency': currency.toLowerCase(),
        'payment_method_types[]': 'card'
      };

      final response = await Dio().post(
        "https://api.stripe.com/v1/payment_intents",
        data: body,
        options: Options(
          headers: {
            "Authorization": "Bearer ${dotenv.env['STRIPE_SECRET_KEY'] ?? 'MISSING_SECRET'}",
            "Content-Type": "application/x-www-form-urlencoded",
          },
        ),
      );

      print("🟢 Stripe response: ${response.data}");
      return response.data as Map<String, dynamic>;

    } catch (e) {
      print("🔴 Error in createPayment: $e");
      Utils.toastMessage('Payment creation error: $e');
      rethrow;
    }
  }

  Future<bool> displayPaymentSheet() async {
    print("🟡 Trying to show payment sheet...");

    try {
      await Stripe.instance.presentPaymentSheet();
      Utils.toastMessage("Payment successful");
      print("🟢 Payment successful from Stripe sheet");
      return true;

    } on StripeException catch (e) {
      print("🔴 StripeException: ${e.error.localizedMessage}");
      Utils.toastMessage("Payment cancelled or failed: ${e.error.localizedMessage}");
      return false;

    } catch (e) {
      print("🔴 General exception in displayPaymentSheet: $e");
      Utils.toastMessage("Unexpected error: ${e.toString()}");
      return false;
    }
  }

  int calculateAmount(String amount) {
    final calculated = (double.parse(amount) * 100).round();
    print("🔵 calculateAmount: $amount -> $calculated");
    return calculated;
  }
}
