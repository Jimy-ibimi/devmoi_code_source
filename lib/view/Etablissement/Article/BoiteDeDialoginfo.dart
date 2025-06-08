import 'package:flutter/material.dart';

Future<void> showMyDialogInfodemedicine(
    BuildContext context, Map<String, dynamic> modifie) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: true, // Utilisateur doit appuyer sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text("Detail de l'article."),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Nom : ${modifie["nom"]}",
                    style: TextStyle(fontSize: 15),
                  ),
                  Divider(),
                  Text(
                    "Description : ${modifie["description"]}",
                    style: TextStyle(fontSize: 15),
                  ),
                  Divider(),
                  Text(
                    "Prix : ${modifie["prix"]} fc",
                    style: TextStyle(fontSize: 15),
                  ),
                  Divider(),
                  Text(
                    "Quantite : ${modifie["quantite"]}",
                    style: TextStyle(fontSize: 15),
                  ),
                  Divider(),
                  Text(
                    "Date d'expiration : ${DateTime.parse(modifie["date d'expiration"])}",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
