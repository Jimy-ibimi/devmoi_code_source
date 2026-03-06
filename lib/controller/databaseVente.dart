import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/modele/modeleArticle.dart';

class Databasevente {
  Future<void> ajoutervente(Map<String, dynamic> etablissement, String vendeur,
      String client, final produits, final total) async {
    // Créez une instance de Firestore
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      for (var element in produits) {
        final ModeleArticle article = ModeleArticle(
          nom: element["nom"],
          description: element["description"],
          quantite: element["quantite"],
          prix: element["prix"],
          dateExpiration: DateTime.parse(element["date d'expiration"]),
        );

        // Rechercher l'article à modifier dans la sous-collection 'articles'
        var produitsSnapshot = await doc.reference
            .collection('articles')
            .where('nom', isEqualTo: article.nom)
            .get();

        for (var produitDoc in produitsSnapshot.docs) {
          // Vérifier si la quantité est suffisante
          int nouvelleQuantite =
              (produitDoc["quantite"] as int) - article.quantite;

          if (nouvelleQuantite >= 0) {
            // Mettre à jour l'article avec les nouvelles données
            await produitDoc.reference.update({
              "nom": article.nom,
              "description": article.description,
              "prix": article.prix,
              "quantite": nouvelleQuantite, // Mettre à jour la quantité
              "date d'expiration": article.dateExpiration.toIso8601String(),
            });
          } else {
            print("Quantité insuffisante pour l'article: ${article.nom}");
          }
        }
      }
    }
    for (var doc in querySnapshot.docs) {
      // Rechercher les agents dans la sous-collection 'agent'
      String nomAgentRecherche = vendeur.toLowerCase();
      var agentsSnapshot = await doc.reference
          .collection('agent')
          .where(
            'email',
            isEqualTo: Auth().currentUser!.email.toString(),
          )
          .get();
      if (Auth().currentUser!.email.toString() == etablissement["email"]) {
        querySnapshot.docs.first.reference.update({
          "caisse admin": FieldValue.increment(total),
        });
        querySnapshot.docs.first.reference.update({
          "caisse etablissement": FieldValue.increment(total),
          "chiffre d'affaire": FieldValue.increment(total),
          "abonnement": FieldValue.increment(100),
        });
        await verifierEtCreerDocumentSiDateAujourdhui(
            etablissement, total, vendeur, client, produits);
      } else {
        if (agentsSnapshot.docs.isNotEmpty) {
          // Si l'agent existe, mettez à jour la caisse de l'agent
          agentsSnapshot.docs.first.reference.update({
            "caisse": FieldValue.increment(total),
          });
        } else {
          // Si l'agent n'existe pas, vous pouvez choisir de créer un nouveau document ou de gérer l'erreur
          print("Agent non trouvé: $nomAgentRecherche");
        }
        querySnapshot.docs.first.reference.update({
          "caisse etablissement": FieldValue.increment(total),
          "chiffre d'affaire": FieldValue.increment(total),
          "abonnement": FieldValue.increment(100),
        });
        await verifierEtCreerDocumentSiDateAujourdhui(
            etablissement, total, vendeur, client, produits);
      }
    }
  }

  Future<Map<String, List<Map<String, dynamic>>>> recupererVentes(
    Map<String, dynamic> etablissement,
  ) async {
    // Créez une instance de Firestore
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Récupérer les ventes de la sous-collection 'vente'
      var ventesSnapshot = await doc.reference.collection('vente').get();

      // Créer un Map pour stocker les ventes par jour
      Map<String, List<Map<String, dynamic>>> ventesParJour = {};

      for (var doc in ventesSnapshot.docs) {
        var data = doc.data();
        DateTime dateVente = DateTime.parse(
            data['date de vente']); // Assurez-vous que c'est au format correct
        String dateStr =
            "${dateVente.year}-${dateVente.month.toString().padLeft(2, '0')}-${dateVente.day.toString().padLeft(2, '0')}"; // Format YYYY-MM-DD

        // Ajouter la vente au bon jour
        if (!ventesParJour.containsKey(dateStr)) {
          ventesParJour[dateStr] = [];
        }
        ventesParJour[dateStr]!.add(data);
      }
      print(ventesParJour);
      return ventesParJour;
    }

    // Throw an exception if no data is returned
    throw Exception("No data found for the given etablissement.");
  }

  Future<void> verifierEtCreerDocumentSiDateAujourdhui(
      Map<String, dynamic> etablissement,
      double total,
      var vendeur,
      var client,
      var produits) async {
    // Référence à la collection
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();
    // Récupérer tous les documents de la collection
    var snapshot = await querySnapshot.docs.first.reference
        .collection('vente du jour')
        .get();
    var ventejournalier =
        querySnapshot.docs.first.reference.collection('vente du jour');
    DateTime aujourdhui = DateTime.now();
    String dateAujourdhuiStr =
        "${aujourdhui.year}-${aujourdhui.month.toString().padLeft(2, '0')}-${aujourdhui.day.toString().padLeft(2, '0')}"; // Format YYYY-MM-DD

    bool documentTrouve = false;

    // Parcourir tous les documents
    for (var doc in snapshot.docs) {
      Timestamp timestamp = doc['date de vente'];
      DateTime dateVente = timestamp.toDate();
      String dateVenteStr =
          "${dateVente.year}-${dateVente.month.toString().padLeft(2, '0')}-${dateVente.day.toString().padLeft(2, '0')}";

      if (dateVenteStr == dateAujourdhuiStr) {
        documentTrouve = true;
        var docRef = ventejournalier.doc(doc.id);
        docRef.collection("vente").add({
          "vendeur": vendeur,
          "client": client,
          "produits": produits,
          "total": total,
        });
        docRef.update({
          "total": FieldValue.increment(total),
        });
        print('Le document avec la date de vente aujourd\'hui existe déjà.');
        break;
      }
    }

    // Si aucun document n'a été trouvé pour aujourd'hui, on le crée
    if (!documentTrouve) {
      final docRef = await ventejournalier.add({
        "date de vente": DateTime.now(),
        "total": total,
      });
      await docRef.collection("vente").add({
        "vendeur": vendeur,
        "client": client,
        "produits": produits,
        "total": total,
      });
      print('Document créé avec succès.');
    }
  }

  Future<List<Map<String, dynamic>>> recupererVenteJournalier(
      Map<String, dynamic> etablissement) async {
    // Référence à la collection
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();
    // Récupérer tous les documents de la collection
    var snapshot = await querySnapshot.docs.first.reference
        .collection('vente du jour')
        .get();
    List<Map<String, dynamic>>? ventes = [];

    // Convertir les documents en une liste de maps
    ventes = snapshot.docs
        .map((doc) {
          return {...doc.data()};
        })
        .toList()
        .cast<Map<String, dynamic>>();

    return ventes;
  }

  Future<List<Map<String, dynamic>>> recupererfactureJournalier(
      Map<String, dynamic> etablissement) async {
    // Référence à la collection
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();
    // Récupérer tous les documents de la collection
    var snapshot = await querySnapshot.docs.first.reference
        .collection('vente du jour')
        .get();
    List<Map<String, dynamic>>? ventes = [];

    // Convertir les documents en une liste de maps
    ventes = snapshot.docs
        .map((doc) {
          return {...doc.data()};
        })
        .toList()
        .cast<Map<String, dynamic>>();

    return ventes;
  }
}
