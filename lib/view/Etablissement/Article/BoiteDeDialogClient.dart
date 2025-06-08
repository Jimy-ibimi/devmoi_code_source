import 'package:devmoi/controller/PanierProvider.dart';
import 'package:devmoi/view/Etablissement/Article/facturePage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> nomduclient(BuildContext context,
    Map<String, dynamic> etablissement, final vendeur) async {
  final formKey = GlobalKey<FormState>();
  String client = '';
  final panier = Provider.of<Panierprovider>(context, listen: false);
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // Utilisateur doit appuyer  sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("Donner le nom du client"),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration:
                            InputDecoration(labelText: 'le nom du client'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le nom du client';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          client = value.trim();
                        },
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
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
                if (formKey.currentState!.validate()) {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return Facturepage(
                      etablissement: etablissement,
                      vendeur: vendeur,
                      client: client,
                    );
                  }));
                }
              },
              child: const Text("Ajouter"))
        ],
      );
    },
  );
}
