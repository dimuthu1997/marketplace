import 'package:flutter/foundation.dart' hide Category;
import '../models/product.dart';
import '../models/category.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Category> _categories = [];
  bool _isLoading = false;

  List<Product> get products => [..._products];
  List<Category> get categories => [..._categories];
  List<Product> get featuredProducts =>
      _products.where((p) => p.isFeatured).toList();
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    _products = [
      Product(
        id: '1',
        title: 'Wireless Headphones',
        description:
            'High-quality wireless headphones with noise cancellation and long battery life.',
        price: 79.99,
        imageUrl: 'assets/images/products/headphones.jpg',
        categoryId: 'electronics',
        isFeatured: true,
        rating: 4.5,
        reviewCount: 128,
      ),
      Product(
        id: '2',
        title: 'Smart Watch',
        description:
            'Track your fitness, receive notifications, and more with this stylish smartwatch.',
        price: 199.99,
        imageUrl: 'assets/images/products/smartwatch.jpg',
        categoryId: 'electronics',
        isFeatured: true,
        rating: 4.2,
        reviewCount: 87,
      ),
      Product(
        id: '3',
        title: 'Leather Jacket',
        description:
            'Premium leather jacket with a modern fit and classic style.',
        price: 249.99,
        imageUrl: 'assets/images/products/jacket.jpg',
        categoryId: 'fashion',
        isFeatured: true,
        rating: 4.7,
        reviewCount: 56,
      ),
      Product(
        id: '4',
        title: 'Running Shoes',
        description:
            'Comfortable running shoes with advanced cushioning technology.',
        price: 89.99,
        imageUrl: 'assets/images/products/shoes.jpg',
        categoryId: 'fashion',
        isFeatured: false,
        rating: 4.3,
        reviewCount: 94,
      ),
      Product(
        id: '5',
        title: 'Coffee Maker',
        description:
            'Programmable coffee maker with thermal carafe and auto-shutoff.',
        price: 59.99,
        imageUrl: 'assets/images/products/coffee.jpg',
        categoryId: 'home',
        isFeatured: false,
        rating: 4.1,
        reviewCount: 72,
      ),
      Product(
        id: '6',
        title: 'Yoga Mat',
        description:
            'Non-slip yoga mat with extra cushioning for comfortable practice.',
        price: 29.99,
        imageUrl: 'assets/images/products/yoga.jpg',
        categoryId: 'sports',
        isFeatured: false,
        rating: 4.6,
        reviewCount: 203,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    _categories = [
      Category(
        id: 'electronics',
        name: 'Electronics',
        imageUrl: 'assets/images/categories/electronics.jpg',
      ),
      Category(
        id: 'fashion',
        name: 'Fashion',
        imageUrl: 'assets/images/categories/fashion.jpg',
      ),
      Category(
        id: 'home',
        name: 'Home & Garden',
        imageUrl: 'assets/images/categories/home.jpg',
      ),
      Category(
        id: 'sports',
        name: 'Sports',
        imageUrl: 'assets/images/categories/sports.jpg',
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  List<Product> getProductsByCategory(String categoryId) {
    return _products
        .where((product) => product.categoryId == categoryId)
        .toList();
  }

  Product getProductById(String productId) {
    return _products.firstWhere((product) => product.id == productId);
  }
}
