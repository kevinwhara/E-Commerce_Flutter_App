import 'package:flutter/material.dart';
import 'package:ui_ecommerce/pages/account_page.dart';
import 'package:ui_ecommerce/pages/cart_page.dart';
import 'package:ui_ecommerce/pages/home_page.dart';
import 'package:ui_ecommerce/pages/login_page.dart';
import 'package:ui_ecommerce/pages/list_chat.dart';
import 'package:ui_ecommerce/pages/detail_chat.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        'cartPage': (context) => const CartPage(),
        'accountPage': (context) => const AccountPage(),
        'loginPage': (context) => const LoginPage(),
        'ListChat': (context) => const ChatListPage(),
        'DetailChat': (context) => ChatScreen(contactName: 'Nike Official'),

      },
    );
  }
}