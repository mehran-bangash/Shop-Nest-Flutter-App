import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shop_nest/models/order_model.dart';
import 'package:shop_nest/route/route_names.dart';
import 'package:shop_nest/services/auth_services.dart';
import 'package:shop_nest/services/firebase_services.dart';
import 'package:shop_nest/view_model/order_view_model.dart';
import '../../core/widgets/checkout_text.dart';
import '../../core/widgets/checkout_textField.dart';
import '../../services/stripe_service.dart';

class CheckoutScreen extends StatefulWidget {
  final double? totalPrice;
  const CheckoutScreen({super.key, this.totalPrice});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController zipcodeController = TextEditingController();

  String selectedMethod = 'Stripe';

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final double shippingFee = 0.0; // or any value like 100.0
    final double tax = 0.0;
    final orderVm=Provider.of<OrderViewModel>(context);

    final double total = (widget.totalPrice ?? 0) + shippingFee + tax;


    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pushReplacementNamed(context, RouteNames.cartScreen);
          },
            child: Icon(Icons.arrow_back_ios)),
        backgroundColor: Colors.grey.shade200,
        centerTitle: true,
        title: Text(
          "CheckOut",
          style: GoogleFonts.poppins(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CheckoutTextField(hintTitle: "Full Name", controller: fullNameController,keyBoardType: TextInputType.text,validator: (value) {
               if(value ==null || value.isEmpty){
                 return "This field is required.";
               }
            },),
            CheckoutTextField(hintTitle: "Address", controller:addressController,keyBoardType: TextInputType.streetAddress,validator: (value) {
              if(value ==null || value.isEmpty){
                return "This field is required.";
              }
            },),
            Row(
              children: [
                Flexible(
                  child: CheckoutTextField(
                    keyBoardType: TextInputType.name,
                    hintTitle: "City",
                    validator: (value) {
                      if(value ==null || value.isEmpty){
                        return "This field is required.";
                      }
                    },
                    controller: cityController,
                    textFiledWidth: screenWidth * 0.45,
                  ),
                ),
                Flexible(
                  child: CheckoutTextField(
                    keyBoardType: TextInputType.number,
                    hintTitle: "Zip Code",
                    controller: zipcodeController,
                    validator: (value) {
                      if(value ==null || value.isEmpty){
                        return "This field is required.";
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.042,
                vertical: 10,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedMethod,
                    onChanged: (value) {
                      setState(() {
                        selectedMethod = value!;
                      });
                    },
                    isExpanded: true,
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      color: Colors.grey.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                    items: ['Stripe', 'JazzCash'].map((method) {
                      return DropdownMenuItem(
                        value: method,
                        child: Text(method),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            CheckoutText( title: "Subtotal", value: "\$ ${widget.totalPrice?.toStringAsFixed(2)}",),
            CheckoutText(title: "Shipping", value: "\$${shippingFee.toStringAsFixed(2)}"), // Or "\$${shippingFee.toStringAsFixed(2)}"
            CheckoutText(title: "Total", value: "\$ ${total.toStringAsFixed(2)}"),
            SizedBox(height: 80),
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
                onPressed: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const Center(child: CircularProgressIndicator()),
                  );
                  final result = await StripeService.instance.makePayment(widget.totalPrice.toString());
                  Navigator.of(context).pop(); // Remove loading

                  if (result) {
                    final auth = AuthServices.authServices;
                    final firebaseService= FirebaseServices();
                    final orderId =await firebaseService.generateOrderId();

                    final orderModel = OrderModel(
                      orderId: orderId,
                      userId: auth.currentUserId ?? "",
                      totalPrice: total,
                      orderDateTime: DateTime.now(),
                      userFullName: fullNameController.text,
                      userAddress: addressController.text,
                      userZipcode: zipcodeController.text,
                      paymentMethod: selectedMethod,
                    );

                    orderVm.addOrderData(orderModel);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Payment successful")),
                    );

                     Navigator.pushReplacementNamed(context, RouteNames.orderConfirmation);
                  }
                },


                child: Text(
                  "Place Order",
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
    );
  }
}
