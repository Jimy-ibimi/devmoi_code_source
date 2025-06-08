import 'package:devmoi/controller/DatabaseArticle.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/view/Etablissement/Article/ajoutArticleDansPanier.dart';
import 'package:devmoi/view/Etablissement/Article/optionArticle.dart';
import 'package:flutter/material.dart';

class Article extends StatefulWidget {
  Map<String, dynamic> Etablissement;
  final acces;

  Article({
    super.key,
    required this.Etablissement,
    required this.acces,
  });

  @override
  ArticleState createState() => ArticleState();
}

class ArticleState extends State<Article> {
  List<Map<String, dynamic>> nomsDocuments = [];
  List<Map<String, dynamic>> panier = [];
  int produit = 0;
  bool _loading = true;
  Modeleagent? agent;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    agent = Modeleagent(
      nom: widget.acces.nom,
      postnom: "",
      code: "",
      confirmcode: "",
      actif: widget.acces.actif,
      ajoutarticle: widget.acces.ajoutarticle,
      creerarticle: widget.acces.creerarticle,
      decaisse: widget.acces.decaisse,
      engager: widget.acces.engager,
      vendre: widget.acces.vendre,
      etablissement: widget.Etablissement["nom"],
      idetablissement: widget.Etablissement["email"],
      modifierarticle: widget.acces.modifierarticle,
      suprarticle: widget.acces.suprarticle,
      suprventes: widget.acces.suprventes,
      supragent: widget.acces.supragent,
      modifagent: widget.acces.modifagent,
      voiragent: widget.acces.voiragent,
      voirlavente: widget.acces.voirlavente,
      voirlesventes: widget.acces.voirlesventes,
    );
    fetchPharmacie();
  }

  void changeloading() {
    setState(() {
      _loading = false;
    });
  }

  List<Map<String, dynamic>> getpanier() {
    return panier;
  }

  Future<void> fetchPharmacie() async {
    print("voici l'etablissement : ${widget.Etablissement}");
    try {
      List<Map<String, dynamic>> result =
          await DatabaseArticle().GetArticles(widget.Etablissement);
      setState(() {
        nomsDocuments = result;
      });
      changeloading();
    } catch (e) {
      print('Erreur lors de la récupération des données : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("  Article",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Expanded(
            child: _loading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: nomsDocuments.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.all(5),
                        padding: EdgeInsets.all(0),
                        decoration: BoxDecoration(
                            border: Border.all(width: 1),
                            borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: TextButton.icon(
                                onPressed: () {},
                                label: Text(
                                    "${nomsDocuments[index]["nom"]} : ${nomsDocuments[index]["prix"]} fc"),
                                icon: agent!.vendre
                                    ? IconButton(
                                        onPressed: () async {
                                          await AjoutArticlePanier(
                                              context, nomsDocuments[index]);
                                        },
                                        icon:
                                            Icon(Icons.shopping_cart_outlined),
                                      )
                                    : null,
                              ),
                            ),
                            OptionsButton(
                              article: nomsDocuments[index],
                              etablissement: widget.Etablissement,
                              onOptionSelected: () {
                                setState(() {
                                  panier.add(nomsDocuments[index]);
                                  fetchPharmacie();
                                });
                              },
                              acces: agent!,
                              articles: nomsDocuments,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              decoration: InputDecoration(
                  labelText: "Taper le nom de l'article",
                  border: OutlineInputBorder()),
              onChanged: (value) async {
                List<Map<String, dynamic>> recherche = await DatabaseArticle()
                    .SearchArticleByName(
                        widget.Etablissement, value.trim().toLowerCase());
                setState(() {
                  nomsDocuments = recherche != null ? recherche : [];
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
