import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:devmoi/modele/modeleArticle.dart';
import 'package:flutter/material.dart';

class Modifierarticle extends StatefulWidget {
  Map<String, dynamic> etablissement;
  Map<String, dynamic> modifie;
  List<Map<String, dynamic>> articles;
  Modifierarticle(
      {super.key,
      required this.etablissement,
      required this.modifie,
      required this.articles});

  @override
  State<Modifierarticle> createState() => _ModifierarticleState();
}

class _ModifierarticleState extends State<Modifierarticle> {
  var article;
  final formKey = GlobalKey<FormState>();
  bool loading = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    article = ModeleArticle(
      nom: widget.modifie["nom"],
      description: widget.modifie["description"],
      prix: widget.modifie["prix"],
      quantite: widget.modifie["quantite"],
      dateExpiration:
          DateTime.parse(widget.modifie["date d'expiration"]), // Initialisation
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier un article'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    initialValue: widget.modifie["nom"],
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
                    initialValue: widget.modifie["description"],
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
                    initialValue: widget.modifie["prix"].toString(),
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
                  onPressed: loading
                      ? null
                      : () async {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              loading = true;
                            });
                            var existe = false;
                            for (var element in widget.articles) {
                              if (element["nom"].toString().toLowerCase() ==
                                  article.nom.toLowerCase()) {
                                existe = true;
                              }
                            }
                            if (existe == true &&
                                article.nom.toLowerCase() !=
                                    widget.modifie["nom"]
                                        .toString()
                                        .toLowerCase()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Cet article existe déjà"),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Article modifié avec succès"),
                                ),
                              );
                              await DatabaseArticle().UpdateArticle(
                                  widget.modifie["nom"],
                                  article,
                                  widget.etablissement);
                              // ignore: use_build_context_synchronously
                              Navigator.of(context).pop();
                            }
                          }
                          setState(() {
                            loading = false;
                          });
                        },
                  child: loading
                      ? CircularProgressIndicator()
                      : const Text("Modifier")),
            ),
          ],
        ),
      ),
    );
  }
}
