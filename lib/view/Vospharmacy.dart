import 'package:devmoi/controller/databasepharmacy.dart';
import 'package:devmoi/view/creationpharmacie.dart';
import 'package:flutter/material.dart';

class Vospharmacy extends StatefulWidget {
  const Vospharmacy({super.key});

  @override
  State<Vospharmacy> createState() => _VospharmacyState();
}

class _VospharmacyState extends State<Vospharmacy> {
  List<String> nomsDocuments = [];

  @override
  void initState() {
    super.initState();
    fetchPharmacie(); // Appelle la méthode ici
  }

  Future<void> fetchPharmacie() async {
    try {
      // Attendez les données de la base de données
      List<String> result = await Databasepharmacy().fetchpharmacie();
      setState(() {
        nomsDocuments = result; // Mettez à jour la liste
      });
    } catch (e) {
      print('Erreur lors de la récupération des données : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Pharmacie"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: nomsDocuments.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        border: Border.all(width: 1),
                        borderRadius: BorderRadius.circular(10)),
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return Creationpharmacie();
                        }));
                      },
                      label: Text(
                        nomsDocuments[index],
                        textAlign: TextAlign.start,
                      ),
                      icon: Icon(Icons.medical_services_outlined),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
