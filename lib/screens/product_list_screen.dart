import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_api.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ListeState();
}

class _ListeState extends State<ProductListScreen> {
  late Future<List<Product>> _futur;

  @override
  void initState() {
    super.initState();
    _futur = ProductApi().fetchAll(); // une seule fois
  }
}
