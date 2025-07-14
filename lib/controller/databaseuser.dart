import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';

class Databaseuser {
  Future<Map<String, dynamic>?> getEmailAgent(String email) async {
    // Accéder à la collection de l'utilisateur actuel
    var collectionReference = FirebaseFirestore.instance.collection("users");

    // Rechercher l'établissement par nom
    var querySnapshot =
        await collectionReference.where('email', isEqualTo: email).get();

    // Vérifier si des documents ont été trouvés
    if (querySnapshot.docs.isNotEmpty) {
      // Retourner le premier établissement trouvé
      var etablissement = querySnapshot.docs.first;
      return {
        "id": etablissement.id, // Inclure l'ID de l'établissement
        ...etablissement
            .data(), // Assurez-vous que les données sont au bon type
      };
    }

    // Si aucun établissement n'est trouvé, retourner null
    return null;
  }

  Future<void> ajoutetablissement(
      String email, String nometablissement, String emailetablissement) async {
    // Rechercher le document correspondant
    var querySnapshot = await FirebaseFirestore.instance
        .collection("users")
        .where('email', isEqualTo: email)
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.collection('etablissement').add({
        "nom etablissement": nometablissement,
        "email etablissement": emailetablissement,
      });
    }
  }
}
