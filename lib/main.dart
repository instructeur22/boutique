import 'package:flutter/material.dart';
import 'screens/product_list_screen.dart';

void main() => runApp(const BoutiqueApp());

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Boutique',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const ProductListScreen(),
    );
  }
}
