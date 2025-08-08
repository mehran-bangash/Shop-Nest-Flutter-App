import 'package:flutter/material.dart';
import 'package:shop_nest/route/route_names.dart';
import 'package:shop_nest/views/auth/forgot_screen.dart';
import 'package:shop_nest/views/auth/login_screen.dart';
import 'package:shop_nest/views/auth/register_screen.dart';
import 'package:shop_nest/views/cart/cart_screen.dart';
import 'package:shop_nest/views/checkout/checkout_screen.dart';
import 'package:shop_nest/views/home/product_catalog_screen.dart';
import 'package:shop_nest/views/home/product_detail_screen.dart';
import 'package:shop_nest/views/order/order_confirmation.dart';

class AppRoutes {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.productCatalog:
        return MaterialPageRoute(builder: (context) => ProductCatalogScreen());
      case RouteNames.productDetail:
        return MaterialPageRoute(builder: (context) => ProductDetailScreen());
      case RouteNames.cartScreen:
        return MaterialPageRoute(builder: (context) => CartScreen());
      case RouteNames.checkout:
        return MaterialPageRoute(builder: (context) => CheckoutScreen());
      case RouteNames.orderConfirmation:
        return MaterialPageRoute(builder: (context) => OrderConfirmation());
      case RouteNames.forgot:
        return MaterialPageRoute(builder: (context) => ForgotScreen());
      case RouteNames.login:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case RouteNames.register:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(body: Text("No page Route"));
          },
        );
    }
  }
}
