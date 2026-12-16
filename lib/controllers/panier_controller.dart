import 'package:get/get.dart';

import '../models/ligne_panier.dart';
import '../models/product.dart';

/// Contrôleur GetX gérant les lignes et le total du panier.
class PanierController extends GetxController {
  final lignes = <LignePanier>[].obs;

  int get nombre => lignes.fold<int>(0, (n, l) => n + l.quantite);
  double get total =>
      lignes.fold<double>(0, (s, l) => s + l.produit.price * l.quantite);

  /// Ajoute une unité du produit [p] au panier.
  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) {
      lignes.add(LignePanier(p, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  /// Retire une unité du produit [p] et supprime la ligne si la quantité atteint 0.
  void retirer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  /// Vide entièrement le panier.
  void vider() => lignes.clear();
}
