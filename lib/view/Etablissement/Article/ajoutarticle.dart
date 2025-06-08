import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:devmoi/modele/modeleArticle.dart';
import 'package:flutter/material.dart';

class Ajoutarticle extends StatefulWidget {
  Map<String, dynamic> etablissement;
  final VoidCallback onOptionSelected;

  Ajoutarticle(
      {super.key, required this.etablissement, required this.onOptionSelected});

  @override
  State<Ajoutarticle> createState() => _AjoutarticleState();
}

class _AjoutarticleState extends State<Ajoutarticle> {
  bool isloading = false;
  final ModeleArticle article = ModeleArticle(
    nom: '',
    description: '',
    prix: 0.0,
    quantite: 0,
    dateExpiration: DateTime.now(), // Initialisation
  );
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Ajouter un article."),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Form(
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
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isloading
                      ? null
                      : () async {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              isloading = true;
                            });
                            var articleTrouve = await DatabaseArticle()
                                .findFirstArticleByName(
                                    widget.etablissement, article.nom);
                            if (articleTrouve == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Ajout de l\'article en cours...'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              await DatabaseArticle()
                                  .CreateArticle(widget.etablissement, article);
                              // ignore: use_build_context_synchronously
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Article ajouté avec succès.'),
                                ),
                              );
                              widget.onOptionSelected();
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
                            setState(() {
                              isloading = false;
                            });
                          }
                        },
                  child:
                      isloading ? CircularProgressIndicator() : Text("Ajouter"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
