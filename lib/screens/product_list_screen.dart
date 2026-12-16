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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Boutique')),
      body: FutureBuilder<List<Product>>(
        future: _futur,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Erreur : ${snap.error}'));
          }
          final liste = snap.data!;
          return ListView.builder(
            itemCount: liste.length,
            itemBuilder: (context, i) => ListTile(
              title: Text(liste[i].title),
              subtitle: Text('${liste[i].price} \$'),
            ),
          );
        },
      ),
    );
  }
}
