import 'dart:convert';
import 'dart:io' show HttpException;

import 'package:boutique/models/product.dart';
import 'package:boutique/services/product_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  group('Product.fromJson', () {
    test('parse tous les champs et convertit rate depuis rating', () {
      final product = Product.fromJson({
        'id': 1,
        'title': 'Sac à dos',
        'price': 109,
        'category': 'bagagerie',
        'image': 'https://fakestoreapi.com/img/1.jpg',
        'rating': {'rate': 4.5, 'count': 120},
      });

      expect(product.id, 1);
      expect(product.title, 'Sac à dos');
      expect(product.price, 109.0);
      expect(product.category, 'bagagerie');
      expect(product.image, 'https://fakestoreapi.com/img/1.jpg');
      expect(product.rate, 4.5);
    });

    test('retourne 0 pour rate si rating est absent', () {
      final product = Product.fromJson({
        'id': 2,
        'title': 'T-shirt',
        'price': 22.3,
        'category': 'vêtements',
        'image': 'https://fakestoreapi.com/img/2.jpg',
      });

      expect(product.rate, 0.0);
    });
  });

  group('ProductApi.fetchAll', () {
    test('retourne la liste des produits en HTTP 200', () async {
      final client = MockClient((request) async {
        expect(request.url.toString(), 'https://fakestoreapi.com/products');
        return http.Response(
          jsonEncode([
            {
              'id': 1,
              'title': 'Produit A',
              'price': 15.5,
              'category': 'tech',
              'image': 'https://fakestoreapi.com/img/a.jpg',
              'rating': {'rate': 3.9, 'count': 10},
            },
          ]),
          200,
        );
      });
      addTearDown(client.close);
      final api = ProductApi(client: client);

      final produits = await api.fetchAll();

      expect(produits, hasLength(1));
      expect(produits.first.title, 'Produit A');
      expect(produits.first.rate, 3.9);
    });

    test('lève HttpException si le statut est != 200', () async {
      final client = MockClient((_) async => http.Response('Erreur', 500));
      addTearDown(client.close);
      final api = ProductApi(client: client);

      await expectLater(
        api.fetchAll(),
        throwsA(
          isA<HttpException>().having((e) => e.message, 'message', 'Erreur 500'),
        ),
      );
    });
  });
}
