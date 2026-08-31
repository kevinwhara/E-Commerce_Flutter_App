import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'package:ui_ecommerce/pages/account_page.dart';
import 'package:ui_ecommerce/pages/cart_page.dart';
import 'package:ui_ecommerce/pages/home_page.dart';
import 'package:ui_ecommerce/pages/login_page.dart';
import 'package:ui_ecommerce/pages/list_chat.dart';
import 'package:ui_ecommerce/pages/detail_chat.dart';
import 'package:ui_ecommerce/pages/spherepay_page.dart';
import 'package:ui_ecommerce/pages/wishlist_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.data,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/': (context) => const Homepage(),
        '/cart': (context) => const CartPage(),
        '/account': (context) => const AccountPage(),
        '/chat': (context) => const ChatListPage(),
        '/chat/detail': (context) =>
            const ChatScreen(contactName: 'Nike Official'),
        '/spherepay': (context) => const SpherePayPage(),
        '/wishlist': (context) => const WishlistPage(),
      },
    );
  }
}
