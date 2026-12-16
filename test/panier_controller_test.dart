import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const sac = Product(
    id: 1,
    title: 'Sac',
    price: 35,
    category: 'bags',
    image: '',
    rate: 4.5,
  );

  test('ajouter deux fois donne une quantité de 2', () {
    final p = PanierController();
    p.ajouter(sac);
    p.ajouter(sac);
    expect(p.lignes.single.quantite, 2);
    expect(p.total, 70.0);
  });

  test('retirer la dernière unité supprime la ligne', () {
    final p = PanierController()..ajouter(sac);
    p.retirer(sac);
    expect(p.lignes, isEmpty);
  });

  test('retirer décrémente puis vider efface tout le panier', () {
    final p = PanierController()
      ..ajouter(sac)
      ..ajouter(sac);
    p.retirer(sac);
    expect(p.lignes.single.quantite, 1);
    expect(p.nombre, 1);
    p.vider();
    expect(p.lignes, isEmpty);
    expect(p.total, 0.0);
  });
}
