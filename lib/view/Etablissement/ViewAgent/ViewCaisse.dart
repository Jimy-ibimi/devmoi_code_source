import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:flutter/material.dart';

Future<void> showMyDialogInfoCaisse(
    BuildContext context,
    Map<String, dynamic> modifie,
    Modeleagent acces,
    Map<String, dynamic> etablissement) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: true, // Utilisateur doit appuyer sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text("Detail de la caisse."),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(" le solde de la caisse est de : ${modifie["caisse"]}",
                      style: TextStyle(fontSize: 15)),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              try {
                await Databaseagent()
                    .decaisseagent(etablissement, acces, modifie);
                Navigator.of(context).pop();
              } catch (e) {
                print("Erreur lors de la mise à jour de la caisse: $e");
              }
            },
            child: Text("transferer l'argent"),
          )
        ],
      );
    },
  );
}
