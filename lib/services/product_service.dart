import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  // Mock API URL - replace with real backend
  static const String baseUrl = 'https://mockapi.example.com'; // Placeholder

  // Mock products for demo
  static List<Product> mockProducts = [
    Product(
      id: '1',
      name: 'Telur Ayam Kampung',
      description: 'Telur ayam kampung segar, tinggi nutrisi',
      price: 25000,
      stock: 100,
      imageUrl: 'assets/images/onboarding2.png',
      category: 'ayam',
      unit: 'kg',
    ),
    Product(
      id: '2',
      name: 'Telur Ayam Negeri',
      description: 'Telur ayam negeri berkualitas',
      price: 20000,
      stock: 200,
      imageUrl: 'assets/images/onboarding3.png',
      category: 'ayam',
      unit: 'kg',
    ),
    Product(
      id: '3',
      name: 'Telur Bebek',
      description: 'Telur bebek besar dan gurih',
      price: 30000,
      stock: 50,
      imageUrl: 'assets/images/telur_bebek1.jpg',
      category: 'bebek',
      unit: 'kg',
    ),
  ];

  // Get all products
  Future<List<Product>> getProducts() async {
    try {
      // Mock API call
      await Future.delayed(const Duration(milliseconds: 500));
      return mockProducts;
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  // Get product by ID
  Future<Product> getProductById(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      return mockProducts.firstWhere(
        (p) => p.id == id,
        orElse: () => throw Exception('Product not found'),
      );
    } catch (e) {
      throw Exception('Failed to load product: $e');
    }
  }

  // Add new product
  Future<Product> addProduct(Product product) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final newProduct = Product(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: product.name,
        description: product.description,
        price: product.price,
        stock: product.stock,
        imageUrl: product.imageUrl,
        category: product.category,
        unit: product.unit,
      );
      mockProducts.add(newProduct);
      return newProduct;
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  // Update product
  Future<Product> updateProduct(String id, Product updatedProduct) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final index = mockProducts.indexWhere((p) => p.id == id);
      if (index == -1) throw Exception('Product not found');

      final product = Product(
        id: id,
        name: updatedProduct.name,
        description: updatedProduct.description,
        price: updatedProduct.price,
        stock: updatedProduct.stock,
        imageUrl: updatedProduct.imageUrl,
        category: updatedProduct.category,
        unit: updatedProduct.unit,
      );

      mockProducts[index] = product;
      return product;
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  // Delete product
  Future<void> deleteProduct(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      mockProducts.removeWhere((p) => p.id == id);
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }
}
