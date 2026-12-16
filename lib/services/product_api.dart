import 'dart:convert';
import 'dart:io' show HttpException;
import 'package:http/http.dart' as http;
import '../models/product.dart';

/// Service d'accès à l'API des produits (FakeStoreAPI).
class ProductApi {
  /// Crée une instance avec un client HTTP injectable pour les tests.
  ProductApi({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;
  static final _base =
      Uri.parse('https://fakestoreapi.com/products');
  static const _delai = Duration(seconds: 10);

  Future<dynamic> _getJson(Uri uri) async {
    final rep = await _client.get(uri).timeout(_delai);
    if (rep.statusCode != 200) {
      throw HttpException('Erreur ${rep.statusCode}');
    }
    return jsonDecode(rep.body);
  }

  /// Récupère tous les produits depuis FakeStoreAPI.
  Future<List<Product>> fetchAll() async {
    final List<dynamic> data = await _getJson(_base) as List<dynamic>;
    return data
        .map((j) => Product.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  /// Récupère un produit par son identifiant [id] depuis FakeStoreAPI.
  Future<Product> fetchOne(int id) async {
    final data = await _getJson(Uri.parse('$_base/$id'));
    return Product.fromJson(data as Map<String, dynamic>);
  }
}
