import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/modeleArticle.dart';
import 'package:flutter/material.dart';

Future<void> showMyDialog(
    BuildContext context, Map<String, dynamic> etablissement) async {
  final ModeleArticle article = ModeleArticle(
    nom: '',
    description: '',
    prix: 0.0,
    quantite: 0,
    dateExpiration: DateTime.now(), // Initialisation
  );
  final _formKey = GlobalKey<FormState>();

  return showDialog<void>(
    context: context,
    barrierDismissible: false, // Utilisateur doit appuyer sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Ajouter un médicament.'),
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
                        decoration: InputDecoration(labelText: 'Nom'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le nom du médicament';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          article.nom = value;
                        },
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Description'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer une description';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          article.description = value;
                        },
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Prix'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le prix';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          article.prix = double.tryParse(value) ?? 0.0;
                        },
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Quantité'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer la quantité';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          article.quantite = int.tryParse(value) ?? 0;
                        },
                      ),
                      TextFormField(
                        decoration:
                            InputDecoration(labelText: 'Date d\'expiration'),
                        readOnly: true,
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: article.dateExpiration,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2101),
                          );
                          if (pickedDate != null) {
                            article.dateExpiration = pickedDate;
                          }
                        },
                        controller: TextEditingController(
                          text: "${article.dateExpiration.toLocal()}"
                              .split(' ')[0],
                        ),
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
                  await DatabaseArticle().CreateArticle(etablissement, article);

                  Navigator.of(context).pop();
                }
              },
              child: const Text("Ajouter"))
        ],
      );
    },
  );
}
