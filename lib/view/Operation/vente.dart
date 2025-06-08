import 'package:devmoi/controller/databaseAchat.dart';
import 'package:devmoi/controller/databaseVente.dart';
import 'package:flutter/material.dart';

class Vente extends StatefulWidget {
  Map<String, dynamic> Etablissement;
  Vente({super.key, required this.Etablissement});

  @override
  State<Vente> createState() => _VenteState();
}

class _VenteState extends State<Vente> {
  bool _loading = true;
  List<Map<String, dynamic>> nomsDocuments = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchPharmacie();
  }

  void changeloading() {
    setState(() {
      _loading = false;
    });
  }

  Future<void> fetchPharmacie() async {
    try {
      // Attendez les données de la base de données
      List<Map<String, dynamic>> result =
          await Databaseachat().GetAachat(widget.Etablissement);
      setState(() {
        nomsDocuments = result; // Mettez à jour la liste
      });
      changeloading();
    } catch (e) {
      print('Erreur lors de la récupération des données : $e');
    }
    try {
      var listventes =
          await Databasevente().recupererVentes(widget.Etablissement);
      print(listventes);
    } catch (e) {
      print('Erreur lors de la récupération des ventes ');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "  Achats des articles",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: _loading
              ? Center(
                  child: Container(
                    child: Column(
                      children: [
                        CircularProgressIndicator.adaptive(),
                        Text("veuillez passienter...")
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: nomsDocuments.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 221, 177, 163),
                                border: Border.all(width: 1),
                                borderRadius: BorderRadius.circular(10)),
                            margin: EdgeInsets.all(5),
                            padding: EdgeInsets.all(5),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    "Article : ${nomsDocuments[index]["article"]}"),
                                Text(
                                    "Acheteur : ${nomsDocuments[index]["acheteur"]}"),
                                Text(
                                    "Quantite : ${nomsDocuments[index]["quantite"]}"),
                                Text(
                                    "Date : ${DateTime.parse(nomsDocuments[index]["date d'achat"])}")
                              ],
                            )),
                      ],
                    );
                  },
                ),
        ),
        Text(
          "  Vente des articles",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
