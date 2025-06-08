import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:devmoi/modele/modeleArticle.dart';
import 'package:flutter/material.dart';

Future<void> showMyDialog(
    BuildContext context, Map<String, dynamic> proriete) async {
  final ModeleArticle article = ModeleArticle(
    nom: '',
    description: '',
    prix: 0.0,
    quantite: 0,
    dateExpiration: DateTime.now(), // Initialisation
  );
  final formKey = GlobalKey<FormState>();

  return showDialog<void>(
    context: context,
    barrierDismissible: false, // Utilisateur doit appuyer sur le bouton !
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Ajouter un article.'),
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
                        decoration: InputDecoration(labelText: 'Nom'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le nom de l\'article';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          article.nom = value.trim();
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
                          article.description = value.trim();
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
                  var articleTrouve = await DatabaseArticle()
                      .findFirstArticleByName(proriete, article.nom);
                  if (articleTrouve == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ajout de l\'article en cours...'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    await DatabaseArticle().CreateArticle(proriete, article);
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Article ajouté avec succès.'),
                      ),
                    );
                    // ignore: use_build_context_synchronously
                    Navigator.of(context).pop();
                  } else {
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cet article existe déjà.'),
                      ),
                    );
                  }
                }
              },
              child: const Text("Ajouter"))
        ],
      );
    },
  );
}
