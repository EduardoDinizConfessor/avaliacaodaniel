import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart' as cp; // Prefixo para evitar conflito
import 'screens/login_screen.dart';

void main() {
  runApp(const SMHotelApp());
}

class SMHotelApp extends StatelessWidget {
  const SMHotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => cp.CartProvider(), // Usando o prefixo cp
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'S&M Hotel',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
