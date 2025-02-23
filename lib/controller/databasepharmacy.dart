import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';

class Databasepharmacy {
  Future<void> createpharmacy(String nom) async {
    DocumentReference<Map<String, dynamic>> collectionReference =
        FirebaseFirestore.instance
            .collection(Auth().currentUser!.uid)
            .doc(Auth().currentUser!.uid)
            .collection(nom)
            .doc(Auth().currentUser!.uid);
    collectionReference.collection("agent").add({});
    collectionReference.collection("medicament").add({});
    print(collectionReference.id);
    print(FirebaseFirestore.instance
        .collection(Auth().currentUser!.uid)
        .doc(nom)
        .id);
  }
}
