import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/modele/modeleArticle.dart';

class DatabaseArticle {
  Future<void> CreateArticle(
      Map<String, dynamic> etablissement, ModeleArticle article) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.collection('articles').add({
        "nom": article.nom,
        "description": article.description,
        "prix": article.prix,
        "quantite": article.quantite,
        "date d'expiration": article.dateExpiration.toIso8601String(),
      });
    }
  }

  Future<List<Map<String, dynamic>>> GetArticles(
      Map<String, dynamic> etablissement) async {
    List<Map<String, dynamic>> articles = [];

    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Récupérer les articles dans la sous-collection 'produits'
      var produitsSnapshot = await doc.reference.collection('articles').get();

      for (var produitDoc in produitsSnapshot.docs) {
        articles.add({
          ...produitDoc.data(),
        });
      }
    }

    return articles;
  }

  Future<void> DeleteArticleByName(
      Map<String, dynamic> etablissement, String nomArticle) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher l'article à supprimer dans la sous-collection 'produits'
      var produitsSnapshot = await doc.reference
          .collection('articles')
          .where('nom', isEqualTo: nomArticle)
          .get();

      for (var produitDoc in produitsSnapshot.docs) {
        // Supprimer l'article
        await produitDoc.reference.delete();
      }
    }
  }

  Future<List<Map<String, dynamic>>> SearchArticleByName(
      Map<String, dynamic> propriete, String nomArticle) async {
    List<Map<String, dynamic>> articlesTrouves = [];

    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(propriete["email"])
        .where('nom', isEqualTo: propriete["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher tous les articles dans la sous-collection 'articles'
      var produitsSnapshot = await doc.reference.collection('articles').get();

      for (var produitDoc in produitsSnapshot.docs) {
        // Convertir les noms en minuscules pour une recherche insensible à la casse
        String nomArticleDoc = produitDoc['nom'].toString().toLowerCase();
        String nomArticleRecherche = nomArticle.toLowerCase();

        // Vérifier si le nom de l'article contient le nom recherché
        if (nomArticleDoc.contains(nomArticleRecherche)) {
          articlesTrouves.add({
            ...produitDoc.data(),
          });
        }
      }
    }

    return articlesTrouves;
  }

  Future<Map<String, dynamic>?> findFirstArticleByName(
      Map<String, dynamic> etablissement, String article) async {
    // Rechercher le document correspondant à l'établissement
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher les artilces dans la sous-collection 'articles'
      String nomAgentRecherche = article.toLowerCase();
      var agentsSnapshot = await doc.reference
          .collection('articles')
          .where(
            'nom',
            isEqualTo: nomAgentRecherche,
          )
          .get();

      if (agentsSnapshot.docs.isNotEmpty) {
        // Traitement des documents trouvés
        return {
          "id": agentsSnapshot.docs.first.id,
          ...agentsSnapshot.docs.first.data(),
        };
      } else {
        return null; // Aucun agent trouvé avec le nom spécifié
      }
    }
  }

  Future<void> UpdateArticle(String nomArticleActuel, ModeleArticle article,
      Map<String, dynamic> etablissement) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement[
            "email"]) // Utilisez l'email du propriétaire de l'article
        .where('nom', isEqualTo: etablissement["nom"]) // Nom de l'établissement
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher l'article à modifier dans la sous-collection 'articles'
      var produitsSnapshot = await doc.reference
          .collection('articles')
          .where('nom', isEqualTo: nomArticleActuel) // Utiliser le nom actuel
          .get();

      for (var produitDoc in produitsSnapshot.docs) {
        // Mettre à jour l'article avec les nouvelles données
        await produitDoc.reference.update({
          "nom": article.nom, // Nouveau nom de l'article
          "description": article.description,
          "prix": article.prix,
          "quantite": article.quantite,
          "date d'expiration": article.dateExpiration.toIso8601String(),
        });
      }
    }
  }
}
