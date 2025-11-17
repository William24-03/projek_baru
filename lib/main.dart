import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/admin_register_page.dart';
import 'pages/forgot_password_page.dart';
import 'pages/admin_home_page.dart';
import 'pages/user_home_page.dart';
import 'pages/admin_orders_page.dart';
import 'pages/user_orders_page.dart';
import 'pages/user_profile_page.dart';
import 'models/user.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Telur App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFFD700), // Egg yolk yellow
        scaffoldBackgroundColor: const Color(0xFFFFFBF7), // Egg white cream
        secondaryHeaderColor: const Color(0xFFFFF8DC), // Cream color
      ),
      // Halaman awal aplikasi
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/admin_register': (context) => const AdminRegisterPage(),
        '/forgot': (context) => const ForgotPasswordPage(),
        '/admin_home': (context) => const AdminHomePage(),
        '/user_home': (context) => UserHomePage(user: ModalRoute.of(context)!.settings.arguments as User),
        '/admin_orders': (context) => const AdminOrdersPage(),
        '/user_orders': (context) => UserOrdersPage(user: ModalRoute.of(context)!.settings.arguments as User),
        '/user_profile': (context) => UserProfilePage(user: ModalRoute.of(context)!.settings.arguments as User),
      },
    );
  }
}
