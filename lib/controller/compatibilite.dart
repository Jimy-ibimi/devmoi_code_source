import 'package:cloud_firestore/cloud_firestore.dart';

class Compatibilite {
  Future<bool> verifierVersion(String version) async {
    var queryResult = await FirebaseFirestore.instance
        .collection("version")
        .where("version actuel", isEqualTo: version)
        .get();
    if (queryResult.docs.isNotEmpty) {
      // La version est compatible
      print("Version compatible");

      return true;
    } else {
      // La version n'est pas compatible
      print("Version non compatible");
      return false;
    }
  }
}
