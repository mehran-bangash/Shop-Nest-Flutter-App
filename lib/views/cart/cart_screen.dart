import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shop_nest/models/cart_item_model.dart';
import 'package:shop_nest/view_model/cart_view_model.dart';
import 'package:shop_nest/views/checkout/checkout_screen.dart';

class CartScreen extends StatefulWidget {

  const CartScreen({super.key, });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final cartViewModel = Provider.of<CartViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        title: Text(
          "Your Cart",
          style: GoogleFonts.poppins(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.grey.shade200,
      body: Column(
        children: [
          SizedBox(height: 10),
          Expanded(
            child: StreamBuilder<List<CartItemModel>>(
              stream: cartViewModel.showCartItemData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("No items in your cart"));
                }

                final cartItems = snapshot.data!;
                final totalAmount = cartItems.fold(
                  0.0,
                  (sum, item) => sum + (item.totalPrice),
                );

                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: cartItems.length,
                        padding: const EdgeInsets.only(bottom: 16),
                        itemBuilder: (context, index) {
                          final item = cartItems[index];
                          return Dismissible(
                            key: Key(
                              item.productId,
                            ),
                            direction: DismissDirection
                                .endToStart,
                            confirmDismiss: (direction) async {
                              bool confirm = false;

                              await showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: Text("Delete Item"),
                                  content: Text(
                                    "Are you sure you want to remove this item from cart?",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(ctx).pop(false);
                                      },
                                      child: Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        confirm = true;
                                        Navigator.of(ctx).pop(true);
                                      },
                                      child: Text("Delete"),
                                    ),
                                  ],
                                ),
                              );

                              if (confirm) {
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );

                                // Call ViewModel to delete item
                                await cartViewModel.removeCartItem(
                                  item.productId,
                                );

                                // Close loading dialog
                                Navigator.of(context).pop();
                              }

                              return confirm;
                            },

                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Icon(Icons.delete, color: Colors.white),
                            ),

                            child: ListTile(
                              leading: Container(
                                height: screenHeight * 0.24,
                                width: screenWidth * 0.15,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    item.image,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        Icon(Icons.image_not_supported),
                                  ),
                                ),
                              ),
                              title: Text(
                                item.title,
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                "Quantity: ${item.quantity}",
                                style: GoogleFonts.poppins(
                                  color: Colors.blueGrey.shade500,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              trailing: Text(
                                "\$${item.totalPrice.toStringAsFixed(2)}",
                                style: GoogleFonts.poppins(
                                  color: Colors.blueGrey.shade500,
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total",
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "\$${totalAmount.toStringAsFixed(2)}",
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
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
                        onPressed: () {
                          // Checkout logic
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckoutScreen(totalPrice: totalAmount,),
                            ),
                          );
                        },
                        child: Text(
                          "Proceed to Checkout",
                          style: GoogleFonts.poppins(
                            fontSize: 17.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 50),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
