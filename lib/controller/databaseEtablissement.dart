import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/modele/ModeleEtablissement.dart';
import 'package:devmoi/modele/modeleconnexion.dart';

class DatabaseEtablissement {
  Future<void> createEtablissement(Modeleetablissement etablissement) async {
    DateTime now = DateTime.now();
    CollectionReference collectionReference = await FirebaseFirestore.instance
        .collection(Auth().currentUser!.email.toString());
    collectionReference.add({
      "nom": etablissement.nom,
      "proprietaire": etablissement.proprietaire,
      "rccm": etablissement.rccm,
      "adresse": etablissement.adresse,
      "email": etablissement.email,
      "telephone": etablissement.telephone,
      "date de creation": DateTime(
        now.year +
            (now.month == 12 ? 1 : 0), // Gérer le passage à l'année suivante
        (now.month % 12) + 1, // Mois suivant
        now.day,
      ),
      "caisse etablissement": 0,
      "caisse admin": 0,
    });
  }

  Future<Map<String, dynamic>?> getEtablissementParId(
      Modeleconnexion agent) async {
    // Accéder à la collection de l'utilisateur actuel
    var collectionReference =
        FirebaseFirestore.instance.collection(agent.emailetablissement);

    // Rechercher l'établissement par nom
    var documentSnapshot =
        await collectionReference.doc(agent.nometablissement).get();

    // Vérifier si des documents ont été trouvés
    if (documentSnapshot.exists) {
      // Document trouvé, retourner les données sous forme de Map
      return {
        "id": documentSnapshot.id, // Inclure l'ID de l'établissement
        ...?documentSnapshot
            .data(), // Assurez-vous que les données sont au bon type
      };
    } else {
      // Document non trouvé
      print('Document does not exist');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getEtablissementParNom(
      Modeleconnexion agent) async {
    // Accéder à la collection de l'utilisateur actuel
    var collectionReference =
        FirebaseFirestore.instance.collection(agent.emailetablissement);

    // Rechercher l'établissement par nom
    var querySnapshot = await collectionReference
        .where('id', isEqualTo: agent.nometablissement)
        .get();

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

  Future<List<Map<String, dynamic>>> fetchEtablissement() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection(Auth()
            .currentUser!
            .email
            .toString()) // Assurez-vous que le nom est correct
        .get();
    List<Map<String, dynamic>> documentsData = [];
    if (querySnapshot.docs.isEmpty) {
    } else {
      documentsData = querySnapshot.docs.map((doc) {
        final data = {"id": doc.id, ...doc.data() as Map<String, dynamic>};

        return data.isNotEmpty ? data : {"message": "Ce document est vide."};
      }).toList();
    }
    return documentsData;
  }

  // ignore: non_constant_identifier_names
  Future<void> UpdateEtablissement(
      String nometablissement, Modeleetablissement etablissemet) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection(Auth().currentUser!.email.toString())
        .where('nom', isEqualTo: nometablissement)
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.update({
        "nom": etablissemet.nom,
        "rccm": etablissemet.rccm,
        "adresse": etablissemet.adresse,
        "proprietaire": etablissemet.proprietaire,
        "telephone": etablissemet.telephone,
      });
    }
  }

  // ignore: non_constant_identifier_names
  Future<void> UpdateCaisseEtablissement(String nometablissement) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection(Auth().currentUser!.email.toString())
        .where('nom', isEqualTo: nometablissement)
        .get();
    await querySnapshot.docs.first.reference.update({
      "caisse etablissement": 0,
    });
  }

  Future<void> UpdateCaisseProprietaire(String nometablissement) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection(Auth().currentUser!.email.toString())
        .where('nom', isEqualTo: nometablissement)
        .get();
    await querySnapshot.docs.first.reference.update({
      "caisse etablissement": FieldValue.increment(-querySnapshot
          .docs.first["caisse admin"]), // Soustraire la caisse admin
      "caisse admin": 0,
    });
  }

  Future<bool> verfierabonnementetablissement(
      Map<String, dynamic> etablissement) async {
    DateTime now = DateTime.now();
    DateTime creationDate = etablissement["date de creation"].toDate();

    print("Date actuelle: $now");
    print("Date du mois prochain: $creationDate");

    // Vérifiez si nous sommes au même jour du mois prochain
    if (now.year == creationDate.year &&
        now.month == creationDate.month &&
        now.day == creationDate.day) {
      return false; // L'établissement existe mais nous sommes au même jour du mois prochain
    } else if (now.isBefore(creationDate)) {
      return true; // L'établissement existe et nous sommes avant le même jour du mois prochain
    } else {
      return false; // L'établissement existe mais nous sommes après le même jour du mois prochain
    }
  }
}
