import 'package:devmoi/controller/PanierProvider.dart';
import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/modele/modeleconnexion.dart';
import 'package:devmoi/view/Etablissement/Article/ajoutarticle.dart';
import 'package:devmoi/view/Etablissement/Article/articles.dart';
import 'package:devmoi/view/Etablissement/Article/optionPanier.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/FormulaireAjoutAgent.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/agent.dart';
import 'package:devmoi/view/Operation/vente.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeEtablissement extends StatefulWidget {
  Map<String, dynamic> etablissement;
  final Future<void> fetchEtablissement;
  final acces;

  HomeEtablissement(
      {super.key,
      required this.etablissement,
      required this.acces,
      required this.fetchEtablissement});

  @override
  State<HomeEtablissement> createState() => HomeEtablissementState();
}

class HomeEtablissementState extends State<HomeEtablissement> {
  Modeleagent? newagent;
  int pageindex = 0;
  late var ajout;
  Modeleagent? agent;

  @override
  void initState() {
    super.initState();
    final panier = Provider.of<Panierprovider>(context, listen: false);
    panier.viderPanier();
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
      etablissement: widget.etablissement["nom"],
      idetablissement: widget.etablissement["email"],
      modifierarticle: widget.acces.modifierarticle,
      suprarticle: widget.acces.suprarticle,
      suprventes: widget.acces.suprventes,
      supragent: widget.acces.supragent,
      modifagent: widget.acces.modifagent,
      voiragent: widget.acces.voiragent,
      voirlavente: widget.acces.voirlavente,
      voirlesventes: widget.acces.voirlesventes,
    );
    if (agent!.nom != widget.etablissement["proprietaire"]) {
      widget.fetchEtablissement;
    }
  }

  bool isLoading = true;
  Future<void> reloadagent() async {
    Modeleconnexion connexion = Modeleconnexion(
      nometablissement: widget.etablissement["nom"],
      emailetablissement: widget.etablissement["email"],
      motdepasse: "",
      nomagent: agent!.nom,
      postnomagent: "",
    );
    Map<String, dynamic>? connectagent =
        await Databaseagent().loginagent(connexion);
    newagent = Modeleagent(
      actif: connectagent?["actif"],
      creerarticle: connectagent?["creerlarticle"],
      ajoutarticle: connectagent?["ajoutstock"],
      modifierarticle: connectagent?["modifierarticle"],
      suprarticle: connectagent?["suprarticle"],
      suprventes: connectagent?["suprventes"],
      supragent: connectagent?["supragent"],
      modifagent: connectagent?["modifagent"],
      voiragent: connectagent?["voiragent"],
      nom: connectagent?["nom"],
      postnom: connectagent?["postnom"],
      vendre: connectagent?["vendre"],
      code: connectagent?["mot de passe"],
      decaisse: connectagent?["decaisse"],
      engager: connectagent?["engager"],
      confirmcode: connectagent?["confirmcode"],
      idetablissement: connectagent?["idetablissement"],
      etablissement: connectagent?["etablissement"],
      voirlavente: true,
      voirlesventes: connectagent?["voir les ventes"],
    );
    print("voici l'agent : $newagent");
    if (newagent != null) {
      if (agent!.nom != widget.etablissement["proprietaire"]) {
        setState(() {
          agent = newagent;
        });
      }
    } else {
      print("Aucun agent trouvé avec ce nom.");
    }
    print("voici l'agent : ${agent!.creerarticle}");
  }

  Future<void> reloadetablissement() async {
    Modeleconnexion connexion = Modeleconnexion(
      nometablissement: widget.etablissement["id"],
      emailetablissement: widget.etablissement["email"],
      motdepasse: "",
      nomagent: "",
      postnomagent: "",
    );
    var result = await DatabaseEtablissement().getEtablissementParId(connexion);
    if (result != null) {
      print("voici l'etablissement : $result");
      setState(() {
        widget.etablissement = result;
      });
    } else {
      print("Aucun établissement trouvé avec ce nom.");
    }
  }

  @override
  Future<Widget> _getPageForIndex(int index) async {
    switch (index) {
      case 0:
        ajout = agent!.creerarticle;
        print("voici l'agent : $ajout");
        return Article(
          Etablissement: widget.etablissement,
          acces: agent,
        );
      case 1:
        ajout = agent!.engager;
        return Agent(
          Etablissement: widget.etablissement,
          key: UniqueKey(),
          acces: agent,
        );
      case 2:
        ajout = false;
        print("voici l'agent : $ajout");
        return Vente(
          Etablissement: widget.etablissement,
          key: UniqueKey(),
        );
      default:
        reloadagent();
        reloadetablissement();
        ajout = agent!.creerarticle;
        print("voici l'agent : $ajout");
        return Article(
          Etablissement: widget.etablissement,
          acces: agent,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final produits = Provider.of<Panierprovider>(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          Stack(
            children: [
              Optionpanier(
                  etablissement: widget.etablissement, vendeur: agent!.nom),
              Positioned(
                right: 10,
                top: 5,
                child: Container(
                  padding: EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  constraints: BoxConstraints(
                    minWidth: 15,
                    minHeight: 15,
                  ),
                  child: Text(
                    '${produits.produitsLength}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            ],
          )
        ],
        backgroundColor: Colors.blue,
        title: Text("${widget.etablissement["nom"]}"),
      ),
      body: Center(
        child: FutureBuilder<Widget>(
          future: _getPageForIndex(pageindex),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator(); // Show a loading indicator while waiting
            } else if (snapshot.hasError) {
              return Text(
                  'Error: ${snapshot.error}'); // Show error message if any
            } else {
              return snapshot.data ??
                  SizedBox.shrink(); // Display the widget or an empty box
            }
          },
        ),
      ),
      floatingActionButton: ajout
          ? FloatingActionButton(
              onPressed: () async {
                if (pageindex == 0) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return Ajoutarticle(
                      etablissement: widget.etablissement,
                      onOptionSelected: () {
                        setState(() {
                          // Mettre à jour l'état si nécessaire
                          _getPageForIndex(pageindex);
                        });
                      },
                    );
                  }));
                } else if (pageindex == 1) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return Formulaireajoutagent(
                      etablissement: widget.etablissement,
                      onOptionSelected: () {
                        setState(() {
                          // Mettre à jour l'état si nécessaire
                          _getPageForIndex(pageindex);
                        });
                      },
                    ); // Corrigé l'orthographe
                  }));
                }
                setState(() {
                  // Mettre à jour l'état si nécessaire
                  _getPageForIndex(pageindex);
                });
              },
              child: Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: pageindex,
        onDestinationSelected: (int index) {
          setState(() {
            pageindex =
                index; // Appel à setState pour mettre à jour l'interface
          });
          reloadagent();
          reloadetablissement();
        },
        destinations: [
          NavigationDestination(
              icon: Icon(Icons.medication_outlined), label: "Article"),
          NavigationDestination(icon: Icon(Icons.man), label: "Agent"),
          NavigationDestination(
              icon: Icon(Icons.shopping_bag_outlined), label: "Operations"),
        ],
      ),
    );
  }
}
