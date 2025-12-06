import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(ECommerceApp());
}

class ECommerceApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopVista',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Color(0xFFF8F8FB),
        primaryColor: Color(0xFF7C32FF),
        colorScheme: ColorScheme.light(
          primary: Color(0xFF7C32FF),
          secondary: Color(0xFFF19A36),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
