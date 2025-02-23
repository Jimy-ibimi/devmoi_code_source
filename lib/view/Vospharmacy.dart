import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';
import 'package:flutter/material.dart';

class Vospharmacy extends StatefulWidget {
  const Vospharmacy({super.key});

  @override
  State<Vospharmacy> createState() => _VospharmacyState();
}

class _VospharmacyState extends State<Vospharmacy> {
  String pharmacie = "Chargement..."; // Valeur par défaut

  @override
  void initState() {
    super.initState();
    _fetchCollection(); // Appelle la méthode ici
  }

  Future<void> _fetchCollection() async {
    try {
      final docRef = await FirebaseFirestore.instance
          .collection('pharmacie')
          .doc(Auth().currentUser!.uid)
          .get();

      if (docRef.exists) {
        final data = docRef.data();
        final nomPharmacie = data?["nom_pharmcie"] ?? "Nom introuvable";
        setState(() {
          pharmacie = nomPharmacie; // Met à jour l'état
        });
      } else {
        setState(() {
          pharmacie = "Pas de pharmacie"; // Met à jour l'état
        });
      }
    } catch (e) {
      setState(() {
        pharmacie =
            "Erreur lors de la récupération des données"; // Met à jour l'état
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("pharmacie $pharmacie"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(itemBuilder: (context, index) {
                return ListTile(
                  title: Text(pharmacie),
                );
              })
            ],
          ),
        ));
  }
}
