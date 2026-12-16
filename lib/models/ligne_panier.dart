import 'product.dart';

/// Ligne immuable du panier associant un produit et sa quantité.
class LignePanier {
  const LignePanier(this.produit, this.quantite);
  final Product produit;
  final int quantite;

  /// Retourne une nouvelle ligne avec la quantité [q].
  LignePanier avec(int q) => LignePanier(produit, q);
}
