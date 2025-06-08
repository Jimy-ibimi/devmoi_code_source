import 'package:flutter/material.dart';

class Panierprovider with ChangeNotifier {
  List<Map<String, dynamic>> _produits = [];
  get produits => _produits;
  get produitsLength => _produits.length;

  void ajouterProduit(produit) {
    _produits.add(produit);
    notifyListeners();
  }

  void supprimerProduit(produit) {
    _produits.remove(produit);
    notifyListeners();
  }

  void viderPanier() {
    _produits.clear();
    notifyListeners();
  }

  double get total {
    double total = 0.0;
    for (var produit in _produits) {
      total += produit["prix total article"];
    }
    return total;
  }
}
