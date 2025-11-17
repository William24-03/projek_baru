import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class AuthService {
  // Mock API URL - replace with real backend
  static const String baseUrl = 'https://mockapi.example.com'; // Placeholder

  // Mock users for demo (in real app, use backend)
  static List<User> mockUsers = [
    User(
      id: '1',
      email: 'admin@etelur.com',
      password: 'admin123',
      role: 'admin',
      name: 'Admin User',
      phone: '081234567890',
    ),
    User(
      id: '2',
      email: 'user@etelur.com',
      password: 'user123',
      role: 'user',
      name: 'Regular User',
      phone: '081234567891',
    ),
  ];

  // Login function
  Future<User?> login(String email, String password) async {
    // Mock login - in real app, make HTTP request
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // Find user with matching credentials
      final user = mockUsers.firstWhere(
        (u) => u.email == email && u.password == password,
        orElse: () => throw Exception('Invalid credentials'),
      );

      return user;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // Register function
  Future<User> register(String email, String password, String name, String role, String phone) async {
    // Mock register - in real app, make HTTP request
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Check if email already exists
      final existingUser = mockUsers.where((u) => u.email == email);
      if (existingUser.isNotEmpty) {
        throw Exception('Email already exists');
      }

      // Create new user
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        password: password,
        role: role,
        name: name,
        phone: phone,
      );

      mockUsers.add(newUser);
      return newUser;
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // Forgot password - mock implementation
  Future<void> forgotPassword(String email) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      // In real app, send reset email
      print('Password reset email sent to $email');
    } catch (e) {
      throw Exception('Failed to send reset email: $e');
    }
  }
}
