import 'package:cloud_firestore/cloud_firestore.dart';

class Database {
  Future<void> createpharmacy(String id, String pharmacy) async {
    CollectionReference _collectionReference = FirebaseFirestore.instance
        .collection("pharmacie")
        .doc(id)
        .collection(pharmacy)
        .doc(id)
        .collection("medicament");
  }
}
