import 'package:flutter/material.dart';
import '../models/product.dart';
import '../screens/home_screen.dart';
import '../screens/product_list_screen.dart';
import '../screens/product_details_screen.dart';

class Routes {
  static const String home = '/';
  static const String productList = '/product-list';
  static const String productDetails = '/product-details';

  static Map<String, WidgetBuilder> getRoutes() {
    return {home: (context) => const HomeScreen()};
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case productList:
        final args = settings.arguments as Map<String, String?>?;
        return MaterialPageRoute(
          builder: (context) => ProductListScreen(
            categoryId: args?['categoryId'],
            title: args?['title'] ?? 'Products',
          ),
        );
      case productDetails:
        // Extract the product from arguments
        final product = settings.arguments as Product?;
        if (product == null) {
          // Handle the case where no product is provided
          return MaterialPageRoute(
            builder: (context) =>
                const HomeScreen(), // Redirect to home or show error
          );
        }
        return MaterialPageRoute(
          builder: (context) => ProductDetailsScreen(product: product),
        );
      default:
        return MaterialPageRoute(builder: (context) => const HomeScreen());
    }
  }
}
