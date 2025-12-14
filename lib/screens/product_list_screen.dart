import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/app_bar.dart';
import '../utils/constants.dart';
import 'product_details_screen.dart';

class ProductListScreen extends StatelessWidget {
  final String? categoryId;
  final String title;

  const ProductListScreen({Key? key, this.categoryId, required this.title})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: title,
        showBackButton: true,
        showSearch: true,
      ),
      body: Consumer<ProductProvider>(
        builder: (ctx, productProvider, _) {
          List products;

          if (categoryId != null) {
            products = productProvider.getProductsByCategory(categoryId!);
          } else if (title == 'Featured Products') {
            products = productProvider.featuredProducts;
          } else {
            products = productProvider.products;
          }

          if (productProvider.isLoading && products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No products found',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await productProvider.fetchProducts();
            },
            child: GridView.builder(
              padding: const EdgeInsets.all(AppPadding.medium),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: products.length,
              itemBuilder: (ctx, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (ctx) =>
                            ProductDetailsScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
