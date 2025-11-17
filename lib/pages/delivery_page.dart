import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../services/order_service.dart';

class DeliveryPage extends StatefulWidget {
  final User user;
  final Order order;

  const DeliveryPage({super.key, required this.user, required this.order});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  String selectedDeliveryMethod = 'pickup';
  String selectedPaymentMethod = 'cash';

  final List<Map<String, dynamic>> deliveryMethods = [
    {
      'id': 'pickup',
      'name': 'Pickup di Toko',
      'description': 'Ambil pesanan di toko kami',
      'cost': 0,
      'icon': Icons.store,
    },
    {
      'id': 'delivery',
      'name': 'Delivery',
      'description': 'Antar ke alamat Anda',
      'cost': 10000,
      'icon': Icons.delivery_dining,
    },
  ];

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'id': 'cash',
      'name': 'Cash on Delivery',
      'description': 'Bayar saat pesanan sampai',
      'icon': Icons.money,
    },
    {
      'id': 'transfer',
      'name': 'Transfer Bank',
      'description': 'Transfer ke rekening kami',
      'icon': Icons.account_balance,
    },
  ];

  double get deliveryCost {
    final method = deliveryMethods.firstWhere((m) => m['id'] == selectedDeliveryMethod);
    return method['cost'].toDouble();
  }

  double get totalPrice {
    return widget.order.totalPrice + deliveryCost;
  }

  void _confirmOrder() async {
    if (selectedDeliveryMethod == 'delivery' && addressController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter delivery address')),
      );
      return;
    }

    try {
      // Create the order using OrderService
      final orderService = OrderService();
      final orderItems = widget.order.items.map((item) {
        return OrderItem(
          productId: item.productId,
          productName: item.productName,
          price: item.price,
          quantity: item.quantity,
          imageUrl: item.imageUrl,
        );
      }).toList();

      final confirmedOrder = await orderService.createOrder(
        widget.user.id,
        widget.user.name,
        widget.user.phone ?? '',
        orderItems,
        deliveryMethod: selectedDeliveryMethod,
        paymentMethod: selectedPaymentMethod,
        address: selectedDeliveryMethod == 'delivery' ? addressController.text : null,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order confirmed successfully!')),
      );

      // Navigate back to user home page
      Navigator.of(context).pushNamedAndRemoveUntil('/user_home', (route) => false, arguments: widget.user);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to confirm order: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery & Payment'),
        backgroundColor: const Color(0xFFFFD700),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...widget.order.items.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${item.productName} x${item.quantity}'),
                          Text('Rp${(item.price * item.quantity).toStringAsFixed(0)}'),
                        ],
                      ),
                    )),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal'),
                        Text('Rp${widget.order.totalPrice.toStringAsFixed(0)}'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Delivery Method
            const Text(
              'Delivery Method',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...deliveryMethods.map((method) => Card(
              child: RadioListTile<String>(
                title: Text(method['name']),
                subtitle: Text(method['description']),
                secondary: Icon(method['icon']),
                value: method['id'],
                groupValue: selectedDeliveryMethod,
                onChanged: (value) {
                  setState(() {
                    selectedDeliveryMethod = value!;
                  });
                },
              ),
            )),

            const SizedBox(height: 24),

            // Delivery Address (if delivery selected)
            if (selectedDeliveryMethod == 'delivery') ...[
              const Text(
                'Delivery Address',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: addressController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter your delivery address',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Delivery notes (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],

            const SizedBox(height: 24),

            // Payment Method
            const Text(
              'Payment Method',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...paymentMethods.map((method) => Card(
              child: RadioListTile<String>(
                title: Text(method['name']),
                subtitle: Text(method['description']),
                secondary: Icon(method['icon']),
                value: method['id'],
                groupValue: selectedPaymentMethod,
                onChanged: (value) {
                  setState(() {
                    selectedPaymentMethod = value!;
                  });
                },
              ),
            )),

            const SizedBox(height: 24),

            // Total
            Card(
              color: const Color(0xFFFFD700).withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal'),
                        Text('Rp${widget.order.totalPrice.toStringAsFixed(0)}'),
                      ],
                    ),
                    if (deliveryCost > 0) ...[
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Delivery Cost'),
                          Text('Rp${deliveryCost.toStringAsFixed(0)}'),
                        ],
                      ),
                    ],
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Rp${totalPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF27AE60),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _confirmOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF27AE60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'Confirm Order',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
