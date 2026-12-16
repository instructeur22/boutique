import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/panier_controller.dart';
import '../models/product.dart';
import '../services/product_api.dart';

/// Écran de détail d'un produit chargé par identifiant depuis l'API.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.id});

  final int id;

  @override
  State<DetailScreen> createState() => _DetailState();
}

class _DetailState extends State<DetailScreen> {
  Product? _produit;

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final p = await Get.find<ProductApi>().fetchOne(widget.id);
    if (!mounted) return; // l'écran existe-t-il encore ?
    setState(() => _produit = p);
  }

  @override
  Widget build(BuildContext context) {
    final p = _produit;
    return Scaffold(
      appBar: AppBar(title: const Text('Détail')),
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Image.network(
                  p.image,
                  height: 220,
                  errorBuilder: (_, _, _) =>
                      const Icon(Icons.image_not_supported, size: 64),
                ),
                const SizedBox(height: 16),
                Text(
                  p.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text('Prix : ${p.price.toStringAsFixed(2)} \$'),
                Text('Note : ${p.rate} / 5'),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    Get.find<PanierController>().ajouter(p);
                    Get.snackbar('Panier', 'Produit ajouté');
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Ajouter au panier'),
                ),
              ],
            ),
    );
  }
}
