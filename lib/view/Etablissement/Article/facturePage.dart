import 'package:devmoi/controller/PanierProvider.dart';
import 'package:devmoi/view/Etablissement/Article/imprimantePage.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart'; // Assurez-vous d'avoir ajouté intl dans pubspec.yaml

class Facturepage extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  final String vendeur;
  final String client;

  Facturepage({
    super.key,
    required this.etablissement,
    required this.vendeur,
    required this.client,
  });

  @override
  State<Facturepage> createState() => _FacturepageState();
}

class _FacturepageState extends State<Facturepage> {
  @override
  Widget build(BuildContext context) {
    final article = Provider.of<Panierprovider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Etablissement ${widget.etablissement["nom"]}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Column(
                  children: [
                    // Informations sur l'établissement
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(),
                      ),
                      padding: const EdgeInsets.all(8.0),
                      margin: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text("Client : ${widget.client}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("Vendeur: ${widget.vendeur}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                              "Date: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("Etablissement: ${widget.etablissement["nom"]}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("RCCM: ${widget.etablissement["rccm"]}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("Email: ${widget.etablissement["email"]}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                              "Telephone: ${widget.etablissement["telephone"]}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("Adresse: ${widget.etablissement["adresse"]}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        // Ligne d'informations sur l'établissement avec une hauteur augmentée

                        // En-têtes du tableau
                        TableRow(children: [
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Nom",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Prix",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Quantité",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Prix total",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                        ]),
                        // Lignes pour les articles
                        for (var i in article.produits)
                          TableRow(children: [
                            Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(i["nom"])),
                            Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(i["prix"].toString())),
                            Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(i["quantite"].toString())),
                            Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                    (i["prix"] * i["quantite"]).toString())),
                          ]),
                        // Ligne pour le total
                        TableRow(children: [
                          Text(""),
                          Text(""),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("Total",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              article.produits
                                  .fold(0,
                                      (a, b) => a + (b["prix"] * b["quantite"]))
                                  .toString(),
                            ),
                          ),
                        ]),
                      ],
                    ),
                  ],
                ),
                ElevatedButton(
                    onPressed: () {
                      print("article.produits : ${article.produits}");
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return ImprimantePage(
                          produits: article.produits,
                          etablissement: widget.etablissement,
                          vendeur: widget.vendeur,
                          client: widget.client,
                        );
                      }));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [Icon(Icons.print), Text("Imprimer")],
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
