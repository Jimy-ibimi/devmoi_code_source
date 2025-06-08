import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:flutter/material.dart';

class Supprimerarticle extends StatefulWidget {
  Map<String, dynamic> etablissement;
  Map<String, dynamic> modifie;
  VoidCallback onOptionSelected;

  Supprimerarticle(
      {super.key,
      required this.etablissement,
      required this.modifie,
      required this.onOptionSelected});

  @override
  State<Supprimerarticle> createState() => _SupprimerarticleState();
}

class _SupprimerarticleState extends State<Supprimerarticle> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Supprimer un article"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text("Voulez vous supprimer ${widget.modifie["nom"]} ?"),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          setState(() {
                            isLoading = true;
                          });
                          await DatabaseArticle().DeleteArticleByName(
                              widget.etablissement, widget.modifie["nom"]);
                          widget.onOptionSelected();
                          Navigator.of(context).pop();
                        },
                  child: isLoading
                      ? CircularProgressIndicator()
                      : const Text("Oui")),
            ),
          ],
        ),
      ),
    );
  }
}
