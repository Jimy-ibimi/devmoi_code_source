import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';
import 'package:flutter/material.dart';

class Vospharmacy extends StatefulWidget {
  const Vospharmacy({super.key});

  @override
  State<Vospharmacy> createState() => _VospharmacyState();
}

class _VospharmacyState extends State<Vospharmacy> {
  List<String> nomsDocuments = []; // Utilisez une liste

  @override
  void initState() {
    super.initState();
    _fetchCollection(nomsDocuments); // Appelle la méthode ici
  }

  Future<void> _fetchCollection(List<String> nomsDocuments) async {
    try {
      CollectionReference docRef =
          FirebaseFirestore.instance.collection(Auth().currentUser!.uid);

      QuerySnapshot data = await docRef.get();

      // Vérifiez le nombre de documents récupérés
      print("Nombre de documents récupérés : ${data.docs.length}");

      // Vider la liste avant d'ajouter les nouveaux noms
      nomsDocuments.clear();

      if (data.docs.isEmpty) {
        print("Aucun document trouvé dans la collection.");
      }

      for (var element in data.docs) {
        String nom = element.id;
        print("La pharmacie : $nom");
        nomsDocuments.add(element.id);
      }

      print(nomsDocuments);
    } catch (e) {
      print("Erreur lors de la récupération des documents : $e");
      setState(() {
        nomsDocuments
            .clear(); // Vider la liste pour éviter de garder des anciennes valeurs
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("pharmacie"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Text("pharmacie"),
            ],
          ),
        ));
  }
}
