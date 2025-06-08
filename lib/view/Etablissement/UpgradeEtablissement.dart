import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleEtablissement.dart';
import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
Future<void> UpgradeEtablissement(
    BuildContext context, Map<String, dynamic> modifie) async {
  final _formkey = GlobalKey<FormState>();
  Modeleetablissement etablissement = Modeleetablissement(
    adresse: modifie["adresse"],
    nom: modifie["nom"],
    rccm: modifie["rccm"],
    proprietaire: modifie["proprietaire"],
    telephone: modifie["telephone"],
  );

  return showDialog<void>(
    context: context,
    barrierDismissible: false, // Utilisateur doit appuyer sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("Modifier l'etablissement ${etablissement.nom} ."),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Form(
                  key: _formkey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 50, horizontal: 8.0),
                    child: Column(
                      children: [
                        TextFormField(
                            initialValue: etablissement.rccm,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer le RCCM de l'etablissement",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "RCCM de l'etablissement obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.rccm = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            initialValue: etablissement.adresse,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer l'adresse de l'etablissement",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "adresse de l'etablissement obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.adresse = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            initialValue: etablissement.proprietaire,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer votre nom",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "le nom est obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.proprietaire = value.trim();
                            }),
                      ],
                    ),
                  ))
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Annuler'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
              onPressed: () async {
                await DatabaseEtablissement()
                    .UpdateEtablissement(modifie["nom"], etablissement);
                // ignore: use_build_context_synchronously
                Navigator.of(context).pop();
              },
              child: const Text("Modifier"))
        ],
      );
    },
  );
}
