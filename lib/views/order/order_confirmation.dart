import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shop_nest/view_model/order_view_model.dart';
import '../../core/widgets/order_reusable_text.dart';
import '../../models/order_model.dart';
import '../../route/route_names.dart';
class OrderConfirmation extends StatefulWidget {
  const OrderConfirmation({super.key});

  @override
  State<OrderConfirmation> createState() => _OrderConfirmationState();
}

class _OrderConfirmationState extends State<OrderConfirmation> {
  Future<OrderModel?>? _orderFuture;


  @override
  void initState() {
    super.initState();
    _orderFuture = OrderViewModel().getLatestOrderData();
  }


  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    if (_orderFuture == null) {
      final orderVm = Provider.of<OrderViewModel>(context, listen: false);
      _orderFuture = orderVm.getLatestOrderData();
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        leading: Icon(Icons.arrow_back, size: 30),
        title: Text(
          "Order Confirmation",
          style: GoogleFonts.poppins(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<OrderModel?>(
        future: _orderFuture,
        builder: (context, snapshot) {
          print("⏱ Snapshot state: ${snapshot.connectionState}");
          print("📦 Snapshot hasData: ${snapshot.hasData}");
          print("📦 Snapshot data: ${snapshot.data}");
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No order found."));
          }

          final order = snapshot.data!;
          print("User Id:${order.userId}");

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                    left: screenWidth * 0.12, top: screenHeight * 0.03),
                child: Text(
                  "Order placed Successfully!",
                  style: GoogleFonts.poppins(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: screenWidth * 0.05,
                    top: screenHeight * 0.02,
                    right: screenWidth * 0.02),
                child: Text(
                  "Your order has been successfully placed and is on its way. "
                      "You will receive a confirmation email shortly with all the details.",
                  style: GoogleFonts.poppins(
                    fontSize: 16.sp,
                    color: Colors.blueGrey.shade500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              OrderReusableText(title: "Order ID", subtitle: order.orderId),
              OrderReusableText(title: "Total", subtitle: "\$${order.totalPrice}"),
              OrderReusableText(
                title: "Delivery Estimate",
                subtitle: "Estimate delivery: 2-3 business days",
              ),
              SizedBox(height: screenHeight * 0.2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent.shade700,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      RouteNames.productCatalog,
                          (route) => false,
                    );
                  },
                  child: Text(
                    "Back to Home",
                    style: GoogleFonts.poppins(
                      fontSize: 17.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
