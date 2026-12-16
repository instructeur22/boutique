import 'dart:io' show HttpException;

import 'package:boutique/models/product.dart';
import 'package:boutique/services/product_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('fetchAll convertit le JSON en produits', () async {
    final client = MockClient((requete) async => http.Response(
          '[{"id":1,"title":"Sac","price":35,"category":"bags",'
          '"image":"","rating":{"rate":4.5,"count":10}}]',
          200,
        ));
    final produits = await ProductApi(client: client).fetchAll();
    expect(produits.single.price, 35.0);
    expect(produits.single.rate, 4.5);
  });

  test('fetchAll lève une HttpException si statut 500', () async {
    final api = ProductApi(
      client: MockClient((_) async => http.Response('', 500)),
    );
    expect(api.fetchAll(), throwsA(isA<HttpException>()));
  });

  test('fetchOne retourne un produit et 0 si rating absent', () async {
    final client = MockClient((requete) async {
      expect(requete.url.toString(), 'https://fakestoreapi.com/products/3');
      return http.Response(
        '{"id":3,"title":"Veste","price":55.99,"category":"clothing","image":""}',
        200,
      );
    });
    final produit = await ProductApi(client: client).fetchOne(3);
    expect(produit.id, 3);
    expect(produit.price, 55.99);
    expect(produit.rate, 0.0);
  });

  test('fetchOne lève une HttpException si statut 404', () async {
    final api = ProductApi(
      client: MockClient((_) async => http.Response('', 404)),
    );
    expect(api.fetchOne(999), throwsA(isA<HttpException>()));
  });

  test('Product.fromJson utilise 0 si rating est null', () {
    final p = Product.fromJson({
      'id': 2,
      'title': 'T-shirt',
      'price': 22,
      'category': 'clothing',
      'image': '',
      'rating': null,
    });
    expect(p.price, 22.0);
    expect(p.rate, 0.0);
  });
}
