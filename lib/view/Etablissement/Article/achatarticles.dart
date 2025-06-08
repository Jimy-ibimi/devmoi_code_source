import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:devmoi/controller/databaseAchat.dart';
import 'package:devmoi/modele/modeleArticle.dart';
import 'package:flutter/material.dart';

class Achatarticles extends StatefulWidget {
  Map<String, dynamic> etablissement;
  Map<String, dynamic> modifie;
  final VoidCallback onOptionSelected;

  Achatarticles(
      {super.key,
      required this.etablissement,
      required this.modifie,
      required this.onOptionSelected});

  @override
  State<Achatarticles> createState() => _AchatarticlesState();
}

class _AchatarticlesState extends State<Achatarticles> {
  bool loading = false;
  var article;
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

  final _formKey = GlobalKey<FormState>();
  int n = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Achat d'articles"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
          child: Column(
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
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
                    n = int.tryParse(value) ?? 0;
                    article.quantite =
                        n + (widget.modifie["quantite"] as num).toInt();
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
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            loading = true;
                          });
                          await DatabaseArticle().UpdateArticle(
                              widget.modifie["nom"],
                              article,
                              widget.etablissement);

                          article.quantite = n;

                          await Databaseachat().AchatArticle(
                              widget.etablissement,
                              article,
                              widget.etablissement["proprietaire"]);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Article ajouté avec succès"),
                            ),
                          );
                          widget.onOptionSelected();
                          Navigator.of(context).pop();
                        }
                        setState(() {
                          loading = false;
                        });
                      },
                child: loading
                    ? CircularProgressIndicator()
                    : const Text("Ajouter")),
          )
        ],
      )),
    );
  }
}
