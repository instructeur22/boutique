import 'package:get/get.dart';

import '../models/product.dart';
import '../services/product_api.dart';

/// Contrôleur GetX gérant le chargement et la liste des produits.
class ProductController extends GetxController {
  ProductController(this._api);
  final ProductApi _api;

  final produits = <Product>[].obs; // RxList<Product>
  final chargement = false.obs; // RxBool
  final erreur = RxnString(); // String? observable

  @override
  void onInit() {
    super.onInit();
    rafraichir(); // premier chargement
  }

  /// Recharge tous les produits depuis [_api].
  Future<void> rafraichir() async {
    chargement.value = true;
    erreur.value = null;
    try {
      produits.assignAll(await _api.fetchAll());
    } catch (e) {
      erreur.value = 'Impossible de charger les produits';
    } finally {
      chargement.value = false;
    }
  }
}
