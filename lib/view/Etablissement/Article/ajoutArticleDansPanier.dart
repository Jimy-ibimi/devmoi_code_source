import 'package:devmoi/controller/PanierProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> AjoutArticlePanier(
    BuildContext context, Map<String, dynamic> modifie) async {
  final _formKey = GlobalKey<FormState>();
  int n = 0;
  final produits = Provider.of<Panierprovider>(context, listen: false);
  return showDialog<void>(
    context: context,
    barrierDismissible: false, // Utilisateur doit appuyer sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("Ajout de ${modifie["nom"]} dans le panier"),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Quantité'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer la quantité';
                          } else if (int.tryParse(value)! >
                              modifie["quantite"].toInt()) {
                            // Vérification de la quantité
                            return 'stock insuffisant vous avez ${modifie["quantite"]} \n ${modifie["nom"]} dans le stock';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          n = int.tryParse(value) ?? 1;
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
                if (_formKey.currentState!.validate()) {
                  modifie["quantite"] = n;

                  produits.ajouterProduit(modifie);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Article ajouter au panier"),
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              child: const Text("Ajouter dans le panier"))
        ],
      );
    },
  );
}
