import 'package:get/get.dart';

/// Contrôleur GetX gérant les identifiants des produits favoris.
class FavorisController extends GetxController {
  final ids = <int>{}.obs; // RxSet<int>

  bool estFavori(int id) => ids.contains(id);
  int get nombre => ids.length;

  /// Ajoute ou retire [id] des favoris.
  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id); // retire, sinon ajoute
  }
}
