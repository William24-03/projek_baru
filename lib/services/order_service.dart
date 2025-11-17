import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order.dart';
import '../models/product.dart';
import '../models/user.dart';

class OrderService {
  // Mock API URL - replace with real backend
  static const String baseUrl = 'https://mockapi.example.com'; // Placeholder

  // Mock orders for demo
  static List<Order> mockOrders = [
    Order(
      id: '1',
      userId: '2',
      userName: 'Regular User',
      userPhone: '081234567891',
      items: [
        OrderItem(
          productId: '1',
          productName: 'Telur Ayam Kampung',
          price: 25000,
          quantity: 2,
          imageUrl: 'assets/icons/egg.png',
        ),
      ],
      totalAmount: 50000,
      status: 'pending',
      orderDate: DateTime.now().subtract(const Duration(days: 1)),
      deliveryMethod: 'pickup',
      paymentMethod: 'cash',
    ),
  ];

  // Get all orders (for admin)
  Future<List<Order>> getAllOrders() async {
    try {
      // Mock API call
      await Future.delayed(const Duration(milliseconds: 500));
      return mockOrders;
    } catch (e) {
      throw Exception('Failed to load orders: $e');
    }
  }

  // Get orders by user ID (for user)
  Future<List<Order>> getOrdersByUserId(String userId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return mockOrders.where((order) => order.userId == userId).toList();
    } catch (e) {
      throw Exception('Failed to load orders: $e');
    }
  }

  // Create new order
  Future<Order> createOrder(String userId, String userName, String userPhone, List<OrderItem> items, {String deliveryMethod = 'pickup', String paymentMethod = 'cash', String? address}) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final totalAmount = items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

      final newOrder = Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: userId,
        userName: userName,
        userPhone: userPhone,
        items: items,
        totalAmount: totalAmount,
        status: 'pending',
        orderDate: DateTime.now(),
        deliveryMethod: deliveryMethod,
        paymentMethod: paymentMethod,
        address: address,
      );

      mockOrders.add(newOrder);
      return newOrder;
    } catch (e) {
      throw Exception('Failed to create order: $e');
    }
  }

  // Update order status (for admin)
  Future<Order> updateOrderStatus(String orderId, String status) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final orderIndex = mockOrders.indexWhere((order) => order.id == orderId);
      if (orderIndex == -1) throw Exception('Order not found');

      final updatedOrder = Order(
        id: mockOrders[orderIndex].id,
        userId: mockOrders[orderIndex].userId,
        userName: mockOrders[orderIndex].userName,
        userPhone: mockOrders[orderIndex].userPhone,
        items: mockOrders[orderIndex].items,
        totalAmount: mockOrders[orderIndex].totalAmount,
        status: status,
        orderDate: mockOrders[orderIndex].orderDate,
        deliveryMethod: mockOrders[orderIndex].deliveryMethod,
        paymentMethod: mockOrders[orderIndex].paymentMethod,
        address: mockOrders[orderIndex].address,
      );

      mockOrders[orderIndex] = updatedOrder;
      return updatedOrder;
    } catch (e) {
      throw Exception('Failed to update order status: $e');
    }
  }

  // Get order by ID
  Future<Order> getOrderById(String orderId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      return mockOrders.firstWhere(
        (order) => order.id == orderId,
        orElse: () => throw Exception('Order not found'),
      );
    } catch (e) {
      throw Exception('Failed to load order: $e');
    }
  }
}
