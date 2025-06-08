import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/modele/modeleArticle.dart';

class Databaseachat {
  Future<void> AchatArticle(Map<String, dynamic> etablissement,
      ModeleArticle article, String acheteur) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      await doc.reference.collection('achat des articles').add({
        "article": article.nom,
        "quantite": article.quantite,
        "acheteur": acheteur,
        "date d'achat": DateTime.now().toIso8601String(),
      });
    }
  }

  Future<List<Map<String, dynamic>>> GetAachat(
      Map<String, dynamic> etablissement) async {
    List<Map<String, dynamic>> articles = [];

    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Récupérer les articles dans la sous-collection 'achat des articles'
      var produitsSnapshot =
          await doc.reference.collection('achat des articles').get();

      for (var produitDoc in produitsSnapshot.docs) {
        articles.add({
          ...produitDoc.data(),
        });
      }
    }

    return articles;
  }

  Future<List<Map<String, dynamic>>> GetAchatByAgent(
      Map<String, dynamic> etablissement, String agent) async {
    List<Map<String, dynamic>> articles = [];

    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Récupérer les articles dans la sous-collection 'achat des articles'
      var produitsSnapshot = await doc.reference
          .collection('achat des articles')
          .where(
            'acheteur',
            isEqualTo: agent,
          )
          .get();

      for (var produitDoc in produitsSnapshot.docs) {
        articles.add({
          ...produitDoc.data(),
        });
      }
    }

    return articles;
  }
}
