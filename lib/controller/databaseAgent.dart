import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/modele/modeleconnexion.dart';

class Databaseagent {
  Future<void> CreateAgent(
      Map<String, dynamic> etablissement, Modeleagent agent) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      await doc.reference.collection('agent').add({
        "nom": agent.nom,
        "postnom": agent.postnom,
        "email": agent.code,
        "modifierarticle": agent.modifierarticle,
        "suprarticle": agent.suprarticle,
        "suprventes": agent.suprventes,
        "actif": agent.actif,
        "vendre": agent.vendre,
        "ajoutstock": agent.ajoutarticle,
        "decaisse": agent.decaisse,
        "engager": agent.engager,
        "creerarticle": agent.creerarticle,
        "idetablissement": etablissement["email"],
        "etablissement": etablissement["nom"],
        "voiragent": agent.voiragent,
        "modifagent": agent.modifagent,
        "supragent": agent.supragent,
        "creerlarticle": agent.creerarticle,
        "voir les ventes": agent.voirlesventes,
        "voirlavente": agent.voirlavente,
      });
    }
  }

  Future<void> UpgradeAgent(Map<String, dynamic> etablissement,
      Modeleagent agent, String emailagent) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();
    for (var doc in querySnapshot.docs) {
      // Rechercher l'article à modifier dans la sous-collection 'articles'
      var produitsSnapshot = await doc.reference
          .collection('agent')
          .where('email', isEqualTo: emailagent) // Utiliser l'email actuel
          .get();
      for (var doc in produitsSnapshot.docs) {
        await doc.reference.update({
          "nom": agent.nom,
          "postnom": agent.postnom,
          "email": agent.code,
          "modifierarticle": agent.modifierarticle,
          "suprarticle": agent.suprarticle,
          "suprventes": agent.suprventes,
          "actif": agent.actif,
          "vendre": agent.vendre,
          "ajoutstock": agent.ajoutarticle,
          "decaisse": agent.decaisse,
          "engager": agent.engager,
          "creerarticle": agent.creerarticle,
          "idetablissement": etablissement["email"],
          "etablissement": etablissement["nom"],
          "voiragent": agent.voiragent,
          "modifagent": agent.modifagent,
          "supragent": agent.supragent,
          "creerlarticle": agent.creerarticle,
          "voir les ventes": agent.voirlesventes,
          "voirlavente": agent.voirlavente,
        });
      }
    }
  }

  Future<List<Map<String, dynamic>>> fetchAgent(
      Map<String, dynamic> etablissement) async {
    List<Map<String, dynamic>> articles = [];

    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Récupérer les articles dans la sous-collection 'produits'
      var produitsSnapshot = await doc.reference.collection('agent').get();

      for (var produitDoc in produitsSnapshot.docs) {
        articles.add({
          "id": produitDoc.id,
          ...produitDoc.data(),
        });
      }
    }
    return articles;
  }

  Future<Map<String, dynamic>?> findFirstAgentByName(
      Map<String, dynamic> etablissement, String nomAgent) async {
    // Rechercher le document correspondant à l'établissement
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher les agents dans la sous-collection 'agent'
      String nomAgentRecherche = nomAgent.toLowerCase();
      var agentsSnapshot = await doc.reference
          .collection('agent')
          .where(
            'nom',
            isEqualTo: nomAgentRecherche,
          )
          .get();

      if (agentsSnapshot.docs.isNotEmpty) {
        // Traitement des documents trouvés
        print("on a trouvé l'agent $nomAgentRecherche");
        return {
          "id": agentsSnapshot.docs.first.id,
          ...agentsSnapshot.docs.first.data(),
        };
      } else {
        print("Aucun agent trouvé avec le nom $nomAgentRecherche.");
        return null; // Aucun agent trouvé avec le nom spécifié
      }
    }
  }

  Future<Map<String, dynamic>?> findFirstAgentByemail(
      Map<String, dynamic> etablissement, String nomAgent) async {
    // Rechercher le document correspondant à l'établissement
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher les agents dans la sous-collection 'agent'
      var agentsSnapshot = await doc.reference
          .collection('agent')
          .where(
            'email',
            isEqualTo: nomAgent,
          )
          .get();

      if (agentsSnapshot.docs.isNotEmpty) {
        // Traitement des documents trouvés
        print("on a trouvé l'agent $nomAgent");
        return {
          "id": agentsSnapshot.docs.first.id,
          ...agentsSnapshot.docs.first.data(),
        };
      } else {
        print("Aucun agent trouvé avec le nom $nomAgent.");
        return null; // Aucun agent trouvé avec le nom spécifié
      }
    }
    return null;
  }

  Future<void> deleteagent(
      Map<String, dynamic> etablissement, String emailagent) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    var user = await FirebaseFirestore.instance
        .collection("users")
        .where('email', isEqualTo: emailagent)
        .get();

    for (var doc in querySnapshot.docs) {
      // Rechercher l'agent à supprimer dans la sous-collection 'produits'
      var produitsSnapshot = await doc.reference
          .collection('agent')
          .where('email', isEqualTo: emailagent)
          .get();

      for (var produitDoc in produitsSnapshot.docs) {
        // Supprimer l'article
        await produitDoc.reference.delete();
      }

      for (var oneuser in user.docs) {
        // Supprimer l'utilisateur
        var produitsSnapshot = await oneuser.reference
            .collection('etablissement')
            .where('nom etablissement', isEqualTo: doc.reference.id)
            .get();
        for (var produitDoc in produitsSnapshot.docs) {
          await produitDoc.reference.delete();
        }
      }
    }
  }

  Future<void> updateAgent(Map<String, dynamic> etablissement,
      Modeleagent agent, String ancienNom) async {
    // Rechercher le document correspondant à l'établissement
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();

    // Parcourir chaque document trouvé
    for (var doc in querySnapshot.docs) {
      // Rechercher l'agent dans la sous-collection 'agent'
      var agentSnapshot = await doc.reference
          .collection('agent')
          .where('nom',
              isEqualTo: ancienNom) // Rechercher l'agent par l'ancien nom
          .get();

      // Mettre à jour l'agent s'il existe
      if (agentSnapshot.docs.isNotEmpty) {
        var agentDoc =
            agentSnapshot.docs.first; // On prend le premier agent trouvé
        await agentDoc.reference.update({
          "nom": agent.nom,
          "postnom": agent.postnom,
          "mot de passe": agent.code,
          "confirmcode": agent.confirmcode,
          "modifierarticle": agent.modifierarticle,
          "suprarticle": agent.suprarticle,
          "suprventes": agent.suprventes,
          "actif": agent.actif,
          "vendre": agent.vendre,
          "ajoutstock": agent.ajoutarticle,
          "decaisse": agent.decaisse,
          "engager": agent.engager,
          "creerarticle": agent.creerarticle,
          "idetablissement": etablissement["email"],
          "etablissement": etablissement["nom"],
          "voiragent": agent.voiragent,
          "modifagent": agent.modifagent,
          "supragent": agent.supragent,
          "creerlarticle": agent.creerarticle,
          "voir les ventes": agent.voirlavente,
        });
      } else {
        print("Aucun agent trouvé avec le nom $ancienNom .");
      }
    }
  }

  Future<Map<String, dynamic>?> loginagent(
      String emailetablissement, String nometablissement) async {
    try {
      // Rechercher le document correspondant
      var querySnapshot = await FirebaseFirestore.instance
          .collection(emailetablissement)
          .doc(nometablissement)
          .get();

      // Parcourir chaque document trouvé
      // Récupérer l'agent dans le document
      var produitsSnapshot = await querySnapshot.reference
          .collection('agent')
          .where("email", isEqualTo: Auth().currentUser!.email.toString())
          .get();
      print(Auth().currentUser!.email.toString());
      // Vérifier si un agent a été trouvé
      if (produitsSnapshot.docs.isNotEmpty) {
        var produitDoc =
            produitsSnapshot.docs.first; // Prendre le premier agent trouvé
        return {
          ...produitDoc.data(), // Ajouter les données de l'agent
        };
      }

      // Si aucun agent n'est trouvé, retourner null
      return null;
    } catch (e) {
      print("Erreur lors de la connexion de l'agent: $e");
      return null; // Retourner null en cas d'erreur
    }
  }

  Future<List<Map<String, dynamic>>> recupereetblissementdansagent() async {
    List<Map<String, dynamic>> articles = [];
    // Récupérer l'email de l'agent connecté
    var querySnapshot = await FirebaseFirestore.instance
        .collection("users")
        .where("email", isEqualTo: Auth().currentUser!.email.toString())
        .get();

    for (var doc in querySnapshot.docs) {
      // Récupérer les articles dans la sous-collection 'produits'
      var produitsSnapshot =
          await doc.reference.collection('etablissement').get();

      for (var produitDoc in produitsSnapshot.docs) {
        articles.add({
          "id": produitDoc.id,
          ...produitDoc.data(),
        });
      }
    }
    return articles;
  }

  Future<void> decaisseagent(Map<String, dynamic> etablissement,
      Modeleagent acces, Map<String, dynamic> agent) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection(etablissement["email"])
        .where('nom', isEqualTo: etablissement["nom"])
        .get();
    // Rechercher l'agent
    var produitsSnapshot = await querySnapshot.docs.first.reference
        .collection('agent')
        .where('email', isEqualTo: agent["email"])
        .get();

    // initialiser la caisse de l'agent .
    await produitsSnapshot.docs.first.reference.update({
      "caisse": 0,
    });

    // Rechercher l'agent
    var agentsSnapshot = await querySnapshot.docs.first.reference
        .collection('agent')
        .where('email', isEqualTo: Auth().currentUser!.email.toString())
        .get();

    if (Auth().currentUser!.email.toString() == etablissement["email"]) {
      await querySnapshot.docs.first.reference.update({
        "caisse admin": FieldValue.increment(agent["caisse"]),
      });
    } else {
      await agentsSnapshot.docs.first.reference.update({
        "caisse": FieldValue.increment(agent["caisse"]),
      });
    }
  }
}
