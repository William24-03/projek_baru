import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order.dart';
import '../models/product.dart';
import '../models/user.dart';
import 'notification_service.dart';

class OrderService {
  // Mock API URL - replace with real backend
  static const String baseUrl = 'https://mockapi.example.com'; // Placeholder

  // Mock orders for demo
  static List<Order> mockOrders = [];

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
  Future<Order> createOrder(String userId, String userName, String userPhone, List<OrderItem> items, {String deliveryMethod = 'pickup', String paymentMethod = 'cod', String? address, double? latitude, double? longitude}) async {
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
        status: paymentMethod == 'cod' ? 'pending' : 'paid',
        orderDate: DateTime.now(),
        deliveryMethod: deliveryMethod,
        paymentMethod: paymentMethod,
        address: address,
        latitude: latitude,
        longitude: longitude,
      );

      mockOrders.add(newOrder);

      // Send notification to admin if payment is made
      if (paymentMethod != 'cod') {
        await _sendPaymentNotificationToAdmin(newOrder);
      }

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
        latitude: mockOrders[orderIndex].latitude,
        longitude: mockOrders[orderIndex].longitude,
      );

      mockOrders[orderIndex] = updatedOrder;

      // Send notification to user about order status update
      await _sendOrderStatusNotification(updatedOrder);

      return updatedOrder;
    } catch (e) {
      throw Exception('Failed to update order status: $e');
    }
  }

  // Send notification for order status updates
  Future<void> _sendOrderStatusNotification(Order order) async {
    final notificationService = NotificationService();

    String title;
    String body;

    switch (order.status) {
      case 'confirmed':
        title = 'Pesanan Dikonfirmasi';
        body = 'Pesanan #${order.id} telah dikonfirmasi dan sedang diproses.';
        break;
      case 'preparing':
        title = 'Pesanan Sedang Dipersiapkan';
        body = 'Pesanan #${order.id} sedang dipersiapkan untuk pengiriman.';
        break;
      case 'ready':
        title = 'Pesanan Siap Diambil';
        body = 'Pesanan #${order.id} sudah siap diambil di toko.';
        break;
      case 'shipped':
        title = 'Pesanan Sedang Dikirim';
        body = 'Pesanan #${order.id} sedang dalam perjalanan menuju alamat Anda.';
        break;
      case 'delivered':
        title = 'Pesanan Telah Sampai';
        body = 'Pesanan #${order.id} telah sampai di alamat tujuan.';
        break;
      case 'cancelled':
        title = 'Pesanan Dibatalkan';
        body = 'Pesanan #${order.id} telah dibatalkan.';
        break;
      default:
        title = 'Update Status Pesanan';
        body = 'Status pesanan #${order.id} telah diperbarui menjadi ${order.status}.';
    }

    await notificationService.showOrderStatusNotification(
      title,
      body,
      {'orderId': order.id, 'status': order.status},
    );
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

  // Send notification to admin when payment is made
  Future<void> _sendPaymentNotificationToAdmin(Order order) async {
    final notificationService = NotificationService();

    final title = 'Pembayaran Baru Diterima';
    final body = 'Pengguna ${order.userName} telah melakukan pembayaran untuk pesanan #${order.id} sebesar Rp${order.totalAmount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    )}';

    await notificationService.showOrderStatusNotification(
      title,
      body,
      {'orderId': order.id, 'type': 'payment', 'amount': order.totalAmount},
    );
  }
}
