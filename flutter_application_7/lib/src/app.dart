import 'package:flutter/material.dart';

import 'pages/intro_page.dart';
import 'pages/shop_page.dart';
import 'pages/cart_page.dart';

class PhoneShopApp extends StatelessWidget {
  const PhoneShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cửa hàng điện thoại',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFBC02D)),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFBC02D),
          foregroundColor: Colors.black,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const IntroPage(),
        '/shop': (_) => const ShopPage(),
        '/cart': (_) => const CartPage(),
      },
    );
  }
}
