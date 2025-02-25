import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';

class Databasepharmacy {
  Future<void> createpharmacy(String nom) async {
    DocumentReference<Map<String, dynamic>> collectionReference =
        FirebaseFirestore.instance
            .collection(Auth().currentUser!.uid)
            .doc(Auth().currentUser!.uid)
            .collection(nom)
            .doc(nom);
    await FirebaseFirestore.instance
        .collection(Auth().currentUser!.uid)
        .doc(nom)
        .set({});
    collectionReference.collection("agent").add({});
    collectionReference.collection("medicament").add({});
    print(collectionReference.id);
    print(FirebaseFirestore.instance
        .collection(Auth().currentUser!.uid)
        .doc(nom)
        .id);
  }

  Future<List<String>> fetchpharmacie() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection(
            Auth().currentUser!.uid) // Assurez-vous que le nom est correct
        .get();
    List<String> documentIds = [];
    if (querySnapshot.docs.isEmpty) {
      print('Aucun document trouvé.');
    } else {
      documentIds = querySnapshot.docs.map((doc) => doc.id).toList();
      print('IDs des documents : $documentIds');
    }
    return documentIds;
  }
}
