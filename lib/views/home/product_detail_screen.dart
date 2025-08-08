import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shop_nest/models/cart_item_model.dart';
import 'package:shop_nest/models/product_model.dart';
import 'package:shop_nest/route/route_names.dart';
import 'package:shop_nest/view_model/cart_view_model.dart';
import 'package:shop_nest/view_model/product_detail_view_model.dart';
import 'package:shop_nest/views/home/product_catalog_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel? productModel;

  const ProductDetailScreen({super.key, this.productModel});



  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final productDetailViewModel =
      Provider.of<ProductDetailViewModel>(context, listen: false);
      productDetailViewModel.setInitialPrice(
          widget.productModel?.productPrice ?? 0.0
      );



    });
  }


  @override
  Widget build(BuildContext context) {
    int starCount = widget.productModel!.productRating!.floor(); // ✅ CORRECT
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final productDetailVM = Provider.of<ProductDetailViewModel>(context);
    final cartViewModel = Provider.of<CartViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        leading: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => ProductCatalogScreen()),
            );
          },
          child: Icon(Icons.arrow_back, size: screenWidth * 0.08),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.favorite, size: screenWidth * 0.08),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AspectRatio(
              aspectRatio:
                  0.9, // Try 4/5, 3/4, 1 etc depending on your image shape
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
                  child: Image.network(
                    widget.productModel!.productImageUrl.toString(),
                    fit: BoxFit.contain, // show full image
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.productModel!.productTitle.toString(),
                  style: GoogleFonts.poppins(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  for (int i = 0; i < starCount; i++)
                    Icon(Icons.star, color: Colors.amber, size: 25),
                  // smaller star
                  SizedBox(width: 3),
                  Text(
                    widget.productModel!.productRating.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    '(${widget.productModel!.productReviewCount} reviews)',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: Colors.blueGrey.shade700,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ReadMoreText(
                "${widget.productModel!.productDescription}",
                trimLines: 5,
                colorClickableText: Colors.blueGrey,
                trimMode: TrimMode.Line,
                trimCollapsedText: '...Read more',
                trimExpandedText: ' Show less',
                style: GoogleFonts.nunito(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.blueGrey.shade700,
                ),
                moreStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "quantity",
                    style: GoogleFonts.poppins(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          productDetailVM.remove();
                        },
                        child: Container(
                          height: screenHeight * 0.03,
                          width: screenWidth * 0.1,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(12),
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.remove,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "${productDetailVM.quantity}",
                        style: GoogleFonts.poppins(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          productDetailVM.add();
                        },
                        child: Container(
                          height: screenHeight * 0.03,
                          width: screenWidth * 0.1,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(12),
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Total Price",
                    style: GoogleFonts.poppins(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "\$ ${productDetailVM.totalPrice.toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.blueGrey.shade800,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                ),
                onPressed: () async {
                  final cartItemModel = CartItemModel(
                    productId: widget.productModel!.productId.toString(),
                    title: widget.productModel!.productTitle.toString(),
                    quantity: productDetailVM.quantity,
                    image: widget.productModel!.productImageUrl.toString(),
                    totalPrice: productDetailVM.totalPrice,
                  );
                  await cartViewModel.storeCartItemData(cartItemModel);
                     Navigator.pushReplacementNamed(context,RouteNames.cartScreen);
                },
                child: Center(
                  child: Text(
                    "Add to Cart",
                    style: GoogleFonts.poppins(
                      fontSize: 18.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
